# ==============================================================================
# Single-File R Shiny App: Bike-Sharing Demand Prediction (Parts A & B)
# Save as: app.R
# ==============================================================================

library(shiny)
library(leaflet)
library(ggplot2)
library(tidyverse)
library(httr)
library(scales)

# Import helper script containing OpenWeather API calls and prediction logic
# (Make sure your OpenWeather API key is set on line 24 of model_prediction.R)
source("model_prediction.R")

# Helper function to generate and validate forecast + prediction data
test_weather_data_generation <- function() {
  city_weather_bike_df <- generate_city_weather_bike_data()
  stopifnot(length(city_weather_bike_df) > 0)
  return(city_weather_bike_df)
}

# ==============================================================================
# 1. USER INTERFACE (UI)
# ==============================================================================
ui <- fluidPage(
  padding = 5,
  titlePanel("Bike-sharing demand prediction app"),
  
  sidebarLayout(
    # Main Panel: Interactive Leaflet Map
    mainPanel(
      leafletOutput("city_bike_map", height = 1000)
    ),
    
    # Sidebar Panel: City Selector & Detailed Forecast Charts
    sidebarPanel(
      selectInput(
        inputId  = "city_dropdown",
        label    = "Cities:",
        choices  = c("All", "Seoul", "Suzhou", "London", "New York", "Paris"),
        selected = "All"
      ),
      
      # Task 1 (Part B): Static 5-day temperature trend line
      plotOutput("temp_line", height = 220),
      
      # Task 2 (Part B): Interactive clickable bike-sharing demand trend line
      plotOutput("bike_line", height = 220, click = "plot_click"),
      verbatimTextOutput("bike_date_output"),
      
      # Task 3 (Part B): Humidity vs. predicted demand correlation plot
      plotOutput("humidity_pred_chart", height = 220)
    )
  )
)

# ==============================================================================
# 2. SERVER LOGIC
# ==============================================================================
server <- function(input, output, session) {
  
  # Define color palette for demand levels
  color_levels <- colorFactor(
    palette = c("green", "yellow", "red"),
    levels  = c("small", "medium", "large")
  )
  
  # Fetch weather forecast and compute predicted bike demand for all 5 cities
  city_weather_bike_df <- test_weather_data_generation()
  
  # Aggregate maximum 5-day predicted bike demand per city for map markers
  cities_max_bike <- city_weather_bike_df %>%
    group_by(CITY_ASCII, LNG, LAT) %>%
    slice_max(BIKE_PREDICTION, n = 1, with_ties = FALSE) %>%
    ungroup()
  
  # Listen to dropdown selection changes
  observeEvent(input$city_dropdown, {
    
    if (input$city_dropdown != "All") {
      # Filter datasets for the selected city
      filtered_city_max <- cities_max_bike %>%
        filter(CITY_ASCII == input$city_dropdown)
      
      filtered_city_weather <- city_weather_bike_df %>%
        filter(CITY_ASCII == input$city_dropdown)
      
      # Render zoomed-in Leaflet marker with DETAILED_LABEL popup
      output$city_bike_map <- renderLeaflet({
        leaflet(data = filtered_city_max) %>%
          addTiles() %>%
          addMarkers(
            lng   = ~LNG,
            lat   = ~LAT,
            popup = ~DETAILED_LABEL
          )
      })
      
      # Part B - Task 1: Temperature trend line
      output$temp_line <- renderPlot({
        ggplot(filtered_city_weather, aes(x = as.POSIXct(FORECASTDATETIME), y = TEMPERATURE)) +
          geom_line(color = "yellow", linewidth = 1) +
          geom_point() +
          geom_text(aes(label = paste0(round(TEMPERATURE), " C")), vjust = -0.6, size = 3) +
          labs(
            title = paste("Temperature Chart of", input$city_dropdown),
            x     = "Time (3 hours ahead)",
            y     = "TEMPERATURE (C)"
          ) +
          theme_minimal()
      })
      
      # Part B - Task 2a: Predicted bike demand trend line
      output$bike_line <- renderPlot({
        ggplot(filtered_city_weather, aes(x = as.POSIXct(FORECASTDATETIME), y = BIKE_PREDICTION)) +
          geom_line(color = "#0072B2", linetype = "dashed", linewidth = 1) +
          geom_point() +
          geom_text(aes(label = round(BIKE_PREDICTION)), vjust = -0.6, size = 3) +
          labs(
            title = paste("Bike-sharing demand prediction of", input$city_dropdown),
            x     = "Time (3 hours ahead)",
            y     = "Predicted Bike Count"
          ) +
          theme_minimal()
      })
      
      # Part B - Task 2b: Click readout for bike demand trend line
      output$bike_date_output <- renderText({
        req(input$plot_click)
        clicked_time <- as.POSIXct(input$plot_click$x, origin = "1970-01-01")
        paste0(
          "Time = ", format(clicked_time, "%Y-%m-%d %H:%M:%S"),
          "\nBikeCountPred = ", round(input$plot_click$y)
        )
      })
      
      # Part B - Task 3: Humidity vs. predicted demand polynomial scatter plot
      output$humidity_pred_chart <- renderPlot({
        ggplot(filtered_city_weather, aes(x = HUMIDITY, y = BIKE_PREDICTION)) +
          geom_point() +
          geom_smooth(method = "lm", formula = y ~ poly(x, 4), color = "red", se = FALSE) +
          labs(
            title = paste("Humidity vs. Bike Prediction in", input$city_dropdown),
            x     = "HUMIDITY",
            y     = "BIKE_PREDICTION"
          ) +
          theme_minimal()
      })
      
    } else {
      # Render overview Leaflet map with color-coded circle markers for all cities
      output$city_bike_map <- renderLeaflet({
        leaflet(data = cities_max_bike) %>%
          addTiles() %>%
          addCircleMarkers(
            lng    = ~LNG,
            lat    = ~LAT,
            radius = ~ifelse(BIKE_PREDICTION_LEVEL == "small", 6,
                             ifelse(BIKE_PREDICTION_LEVEL == "medium", 10, 12)),
            color  = ~color_levels(BIKE_PREDICTION_LEVEL),
            popup  = ~LABEL
          )
      })
    }
  })
}

# ==============================================================================
# 3. LAUNCH APPLICATION
# ==============================================================================
shinyApp(ui = ui, server = server)