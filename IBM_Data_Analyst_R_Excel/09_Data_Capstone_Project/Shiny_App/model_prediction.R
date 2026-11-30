# ==============================================================================
# model_prediction.R
# Generates 5-day weather forecasts and hourly bike-sharing demand predictions
# Supports BOTH live OpenWeather API calls and offline ../data/ or ./data/ CSVs
# ==============================================================================

library(tidyverse)
library(httr)
library(jsonlite)

# Optional: Set your OpenWeatherMap API key here (leave as "" to use local CSVs)
OPENWEATHER_API_KEY <- ""

# Resolve local data directory whether run from project root or Shiny_App/ subfolder
resolve_data_dir <- function() {
  if (dir.exists("data")) return("data")
  if (dir.exists(file.path("..", "data"))) return(file.path("..", "data"))
  stop("Could not locate the 'data/' directory from: ", getwd())
}

# Helper: Min-max normalization using Seoul training bounds
normalize_val <- function(x, min_v, max_v) {
  pmin(pmax((x - min_v) / (max_v - min_v), 0), 1)
}

# Helper: Predict hourly bike demand using a fitted regression model on Seoul data
predict_bike_demand <- function(weather_df) {
  data_dir        <- resolve_data_dir()
  seoul_raw_path  <- file.path(data_dir, "seoul_bike_sharing.csv")
  seoul_norm_path <- file.path(data_dir, "seoul_bike_sharing_converted_normalized.csv")
  
  if (file.exists(seoul_raw_path) && file.exists(seoul_norm_path)) {
    seoul_raw  <- read_csv(seoul_raw_path, show_col_types = FALSE)
    seoul_norm <- read_csv(seoul_norm_path, show_col_types = FALSE)
    
    t_min <- min(seoul_raw$TEMPERATURE); t_max <- max(seoul_raw$TEMPERATURE)
    h_min <- min(seoul_raw$HUMIDITY);    h_max <- max(seoul_raw$HUMIDITY)
    w_min <- min(seoul_raw$WIND_SPEED);  w_max <- max(seoul_raw$WIND_SPEED)
    v_min <- min(seoul_raw$VISIBILITY);  v_max <- max(seoul_raw$VISIBILITY)
    c_min <- min(seoul_raw$RENTED_BIKE_COUNT); c_max <- max(seoul_raw$RENTED_BIKE_COUNT)
    
    fit_lm <- lm(
      RENTED_BIKE_COUNT ~ poly(TEMPERATURE, 4) + poly(HUMIDITY, 2) + WIND_SPEED + VISIBILITY,
      data = seoul_norm
    )
    
    newdata_norm <- weather_df %>%
      transmute(
        TEMPERATURE = normalize_val(TEMPERATURE, t_min, t_max),
        HUMIDITY    = normalize_val(HUMIDITY, h_min, h_max),
        WIND_SPEED  = normalize_val(WIND_SPEED, w_min, w_max),
        VISIBILITY  = normalize_val(VISIBILITY / 10, v_min, v_max)
      )
    
    pred_scaled <- as.numeric(predict(fit_lm, newdata = newdata_norm))
    return(round(pmax(pred_scaled, 0) * (c_max - c_min) + c_min))
  }
  
  return(round(pmax(400 + 30 * weather_df$TEMPERATURE - 4 * weather_df$HUMIDITY, 50)))
}

# Helper: Fetch live 5-day / 3-hour forecast from OpenWeather API for 5 target cities
fetch_live_openweather <- function(cities_df, api_key) {
  all_forecasts <- list()
  
  for (i in seq_len(nrow(cities_df))) {
    city_name <- cities_df$CITY_ASCII[i]
    res <- GET(
      url = "https://api.openweathermap.org/data/2.5/forecast",
      query = list(q = city_name, appid = api_key, units = "metric")
    )
    
    if (status_code(res) == 200) {
      parsed  <- fromJSON(content(res, as = "text", encoding = "UTF-8"), flatten = TRUE)
      fc_list <- parsed$list
      
      all_forecasts[[city_name]] <- tibble(
        CITY_ASCII       = city_name,
        LNG              = cities_df$LNG[i],
        LAT              = cities_df$LAT[i],
        TEMPERATURE      = fc_list$main.temp,
        HUMIDITY         = fc_list$main.humidity,
        WIND_SPEED       = fc_list$wind.speed,
        VISIBILITY       = ifelse(is.null(fc_list$visibility), 10000, fc_list$visibility),
        WEATHER          = sapply(fc_list$weather, function(w) w$main[1]),
        FORECASTDATETIME = fc_list$dt_txt
      )
    }
  }
  
  bind_rows(all_forecasts)
}

# Main exported function called by server.R / app.R
generate_city_weather_bike_data <- function() {
  data_dir      <- resolve_data_dir()
  target_cities <- c("Seoul", "Suzhou", "London", "New York", "Paris")
  
  # 1. Load city coordinates
  world_cities_path <- file.path(data_dir, "world_cities.csv")
  if (file.exists(world_cities_path)) {
    cities_coords <- read_csv(world_cities_path, show_col_types = FALSE) %>%
      filter(CITY_ASCII %in% target_cities) %>%
      group_by(CITY_ASCII) %>%
      slice_max(POPULATION, n = 1, with_ties = FALSE) %>%
      ungroup() %>%
      select(CITY_ASCII, LNG, LAT)
  } else {
    cities_coords <- tibble(
      CITY_ASCII = c("Seoul", "Suzhou", "London", "New York", "Paris"),
      LNG        = c(126.99, 120.62, -0.1275, -73.9352, 2.3522),
      LAT        = c(37.56, 31.30, 51.5072, 40.7306, 48.8566)
    )
  }
  
  # 2. Retrieve forecast data (Live OpenWeather API if key is set, else local CSV)
  weather_df <- tibble()
  if (nzchar(OPENWEATHER_API_KEY)) {
    weather_df <- tryCatch(
      fetch_live_openweather(cities_coords, OPENWEATHER_API_KEY),
      error = function(e) tibble()
    )
  }
  
  if (nrow(weather_df) == 0) {
    local_fc_path <- file.path(data_dir, "cities_weather_forecast.csv")
    weather_df <- read_csv(local_fc_path, show_col_types = FALSE)
    
    # Standardize column names regardless of underscore differences
    names(weather_df) <- toupper(names(weather_df))
    if ("CITY" %in% names(weather_df)) names(weather_df)[names(weather_df) == "CITY"] <- "CITY_ASCII"
    if ("TEMP" %in% names(weather_df)) names(weather_df)[names(weather_df) == "TEMP"] <- "TEMPERATURE"
    if ("FORECAST_DATETIME" %in% names(weather_df)) {
      names(weather_df)[names(weather_df) == "FORECAST_DATETIME"] <- "FORECASTDATETIME"
    }
    
    weather_df <- weather_df %>%
      filter(CITY_ASCII %in% target_cities) %>%
      left_join(cities_coords, by = "CITY_ASCII")
  }
  
  # 3. Generate predictions, demand levels, and Leaflet HTML labels
  city_weather_bike_df <- weather_df %>%
    mutate(
      BIKE_PREDICTION = predict_bike_demand(.),
      BIKE_PREDICTION_LEVEL = factor(
        case_when(
          BIKE_PREDICTION < 1000 ~ "small",
          BIKE_PREDICTION < 2000 ~ "medium",
          TRUE                   ~ "large"
        ),
        levels = c("small", "medium", "large")
      ),
      LABEL = paste0(
        "<b><a href=''>", CITY_ASCII, "</a></b><br>",
        "<b>", WEATHER, "</b><br>"
      ),
      DETAILED_LABEL = paste0(
        "<b><a href=''>", CITY_ASCII, "</a></b><br>",
        "<b>", WEATHER, "</b><br>",
        "Temperature: ", round(TEMPERATURE, 1), " C<br>",
        "Humidity: ", HUMIDITY, " %<br>",
        "Wind Speed: ", WIND_SPEED, " m/s<br>",
        "Visibility: ", VISIBILITY, " m<br>",
        "Forecast Time: ", FORECASTDATETIME, "<br>",
        "<b>Predicted Bike Count: ", BIKE_PREDICTION, "</b>"
      )
    )
  
  return(city_weather_bike_df)
}