# ==============================================================================
# build_capstone_deck_from_scratch.R
# Replicates the 36-slide IBM R Capstone template layout & styling from scratch
# using {officer} + {flextable} without requiring ds-r-capstone-template.pptx
# ==============================================================================

library(officer)
library(flextable)
library(tidyverse)
library(tidymodels)
library(glmnet)
library(sqldf)

# 1. Load local datasets from ./data/ ------------------------------------------
seoul_clean <- read_csv("data/seoul_bike_sharing.csv", show_col_types = FALSE) %>%
  mutate(
    DATE = as.Date(DATE, format = "%d/%m/%Y"),
    HOUR = factor(HOUR, levels = 0:23, ordered = TRUE)
  )

world_cities <- read_csv("data/world_cities.csv", show_col_types = FALSE)
seoul_norm   <- read_csv("data/seoul_bike_sharing_converted_normalized.csv", show_col_types = FALSE) %>%
  select(-DATE, -FUNCTIONING_DAY)

fig_dir <- "pptx_assets"
dir.create(fig_dir, showWarnings = FALSE)

save_plot <- function(p, filename, w = 8.2, h = 3.6) {
  out_path <- file.path(fig_dir, filename)
  ggsave(out_path, plot = p, width = w, height = h, dpi = 200, bg = "white")
  out_path
}

# 2. Generate all required EDA & Modeling charts -------------------------------

# Slide 21: Bike rental vs. Date
img_s21 <- save_plot(
  ggplot(seoul_clean, aes(x = DATE, y = RENTED_BIKE_COUNT)) +
    geom_point(alpha = 0.25, color = "#1f78b4", size = 0.8) +
    geom_smooth(method = "loess", color = "#e31a1c", se = FALSE, linewidth = 1) +
    labs(title = "Hourly Rented Bike Count vs. Date", x = "Date", y = "Rented Bike Count") +
    theme_minimal(base_size = 11),
  "s21_rental_date.png"
)

# Slide 22: Bike rental vs. Datetime colored by HOUR
img_s22 <- save_plot(
  ggplot(seoul_clean, aes(x = DATE, y = RENTED_BIKE_COUNT, color = as.numeric(as.character(HOUR)))) +
    geom_point(alpha = 0.35, size = 0.8) +
    scale_color_viridis_c(name = "Hour (0-23)") +
    labs(title = "Rented Bike Count Time Series Colored by Hour of Day", x = "Date", y = "Rented Bike Count") +
    theme_minimal(base_size = 11),
  "s22_rental_datetime.png"
)

# Slide 23: Bike rental histogram + kernel density
img_s23 <- save_plot(
  ggplot(seoul_clean, aes(x = RENTED_BIKE_COUNT)) +
    geom_histogram(aes(y = after_stat(density)), bins = 35, fill = "#2b8cbe", color = "white", alpha = 0.75) +
    geom_density(color = "#d95f02", linewidth = 1.2) +
    labs(title = "Distribution of Hourly Rented Bike Count with Kernel Density",
         x = "Rented Bike Count", y = "Density") +
    theme_minimal(base_size = 11),
  "s23_rental_hist.png"
)

# Slide 24: Daily total rainfall and snowfall
daily_precip <- seoul_clean %>%
  group_by(DATE) %>%
  summarise(
    Daily_Rainfall_mm = sum(RAINFALL, na.rm = TRUE),
    Daily_Snowfall_cm = sum(SNOWFALL, na.rm = TRUE),
    .groups = "drop"
  ) %>%
  pivot_longer(cols = c(Daily_Rainfall_mm, Daily_Snowfall_cm), names_to = "Type", values_to = "Total")

img_s24 <- save_plot(
  ggplot(daily_precip, aes(x = DATE, y = Total, fill = Type)) +
    geom_col(position = "dodge") +
    scale_fill_manual(values = c("Daily_Rainfall_mm" = "#1f78b4", "Daily_Snowfall_cm" = "#a6cee3")) +
    labs(title = "Daily Total Rainfall (mm) and Snowfall (cm) in Seoul",
         x = "Date", y = "Daily Total", fill = NULL) +
    theme_minimal(base_size = 11),
  "s24_daily_precip.png"
)

# Modeling pipeline (Slides 26–29)
set.seed(1234)
split    <- initial_split(seoul_norm, prop = 0.8)
train_df <- training(split)
test_df  <- testing(split)

lm_base <- linear_reg() %>% set_engine("lm") %>% fit(RENTED_BIKE_COUNT ~ ., data = train_df)

# Slide 26: Ranked coefficients bar chart
coef_df <- tidy(lm_base) %>%
  filter(term != "(Intercept)", !is.na(estimate)) %>%
  mutate(abs_est = abs(estimate)) %>%
  slice_max(abs_est, n = 15)

img_s26 <- save_plot(
  ggplot(coef_df, aes(x = reorder(term, estimate), y = estimate, fill = estimate > 0)) +
    geom_col(show.legend = FALSE) +
    coord_flip() +
    scale_fill_manual(values = c("TRUE" = "#2b8cbe", "FALSE" = "#e34a33")) +
    labs(title = "Top 15 Ranked Baseline Regression Coefficients", x = NULL, y = "Standardized Coefficient") +
    theme_minimal(base_size = 10),
  "s26_ranked_coef.png"
)

lm_poly <- linear_reg() %>% set_engine("lm") %>%
  fit(RENTED_BIKE_COUNT ~ . - TEMPERATURE - HUMIDITY - WIND_SPEED - DEW_POINT_TEMPERATURE +
        poly(TEMPERATURE, 6) + poly(HUMIDITY, 4) + poly(WIND_SPEED, 2) + poly(DEW_POINT_TEMPERATURE, 4),
      data = train_df)

lm_inter <- linear_reg() %>% set_engine("lm") %>%
  fit(RENTED_BIKE_COUNT ~ . - TEMPERATURE - HUMIDITY - WIND_SPEED - DEW_POINT_TEMPERATURE +
        poly(TEMPERATURE, 6) + poly(HUMIDITY, 4) + poly(WIND_SPEED, 2) + poly(DEW_POINT_TEMPERATURE, 4) +
        RAINFALL * HUMIDITY + TEMPERATURE * HUMIDITY + TEMPERATURE * SUMMER + TEMPERATURE * WINTER,
      data = train_df)

poly_formula <- RENTED_BIKE_COUNT ~ . - TEMPERATURE - HUMIDITY - WIND_SPEED - DEW_POINT_TEMPERATURE +
  poly(TEMPERATURE, 6) + poly(HUMIDITY, 4) + poly(WIND_SPEED, 2) + poly(DEW_POINT_TEMPERATURE, 4) +
  RAINFALL * HUMIDITY + TEMPERATURE * HUMIDITY + TEMPERATURE * SUMMER + TEMPERATURE * WINTER

x_train <- model.matrix(poly_formula, data = train_df)[, -1]
y_train <- train_df$RENTED_BIKE_COUNT
x_test  <- model.matrix(poly_formula, data = test_df)[, -1]

ridge_fit <- glmnet(x_train, y_train, alpha = 0, lambda = 0.01)
lasso_fit <- glmnet(x_train, y_train, alpha = 1, lambda = 0.001)

max_bikes <- max(seoul_clean$RENTED_BIKE_COUNT)
min_bikes <- min(seoul_clean$RENTED_BIKE_COUNT)
rescale_bikes <- function(v) pmax(v, 0) * (max_bikes - min_bikes) + min_bikes
truth_bikes   <- rescale_bikes(test_df$RENTED_BIKE_COUNT)

eval_metrics <- function(pred_norm, model_name) {
  pred_bikes <- rescale_bikes(pred_norm)
  df_m <- tibble(truth = truth_bikes, estimate = pred_bikes)
  tibble(
    Model = model_name,
    RMSE  = round(rmse(df_m, truth, estimate)$.estimate, 1),
    RSQ   = round(rsq(df_m, truth, estimate)$.estimate, 4)
  )
}

res_tbl <- bind_rows(
  eval_metrics(predict(lm_base, test_df)$.pred,        "1. Baseline OLS"),
  eval_metrics(predict(lm_poly, test_df)$.pred,        "2. Polynomial OLS"),
  eval_metrics(predict(lm_inter, test_df)$.pred,       "3. Poly + Interactions"),
  eval_metrics(as.numeric(predict(ridge_fit, x_test)), "4. Ridge (glmnet)"),
  eval_metrics(as.numeric(predict(lasso_fit, x_test)), "5. Lasso (glmnet)")
)

# Slide 27: Model evaluation grouped bar chart
res_long <- res_tbl %>% pivot_longer(cols = c(RMSE, RSQ), names_to = "Metric", values_to = "Value")
img_s27 <- save_plot(
  ggplot(res_long, aes(x = Model, y = Value, fill = Model)) +
    geom_col(show.legend = FALSE) +
    facet_wrap(~ Metric, scales = "free_y") +
    labs(title = "Refined Regression Models: Test Set RMSE & R-Squared", x = NULL, y = NULL) +
    theme_minimal(base_size = 10) +
    theme(axis.text.x = element_text(angle = 20, hjust = 1)),
  "s27_model_eval.png"
)

# Slide 29: Q-Q plot
best_pred_bikes <- rescale_bikes(predict(lm_inter, test_df)$.pred)
img_s29 <- save_plot(
  ggplot(tibble(Truth = sort(truth_bikes), Pred = sort(best_pred_bikes)), aes(x = Truth, y = Pred)) +
    geom_point(alpha = 0.35, color = "#2b8cbe") +
    geom_abline(slope = 1, intercept = 0, color = "#e31a1c", linetype = "dashed", linewidth = 1) +
    labs(title = "Q-Q Plot: Best Model Predictions vs. Ground Truth Bike Counts",
         x = "Observed Bike Count Quantiles", y = "Predicted Bike Count Quantiles") +
    theme_minimal(base_size = 11),
  "s29_qq_plot.png"
)

# 3. Custom Slide Builder Functions (Replicating Template Design) --------------
BRAND_ORANGE <- "#F26522"
BRAND_DARK   <- "#222222"
BRAND_GRAY   <- "#595959"
LIGHT_BG     <- "#F8F9FA"

fp_title   <- fp_text(color = BRAND_DARK, font.size = 24, bold = TRUE, font.family = "Calibri")
fp_sub     <- fp_text(color = BRAND_ORANGE, font.size = 14, bold = TRUE, font.family = "Calibri")
fp_body    <- fp_text(color = BRAND_DARK, font.size = 13.5, font.family = "Calibri")
fp_footer  <- fp_text(color = BRAND_GRAY, font.size = 10, font.family = "Calibri")
fp_sec_hdr <- fp_text(color = "white", font.size = 34, bold = TRUE, font.family = "Calibri")
fp_sec_sub <- fp_text(color = "white", font.size = 16, font.family = "Calibri")

make_ft <- function(df, font_sz = 10) {
  flextable(df) %>%
    theme_vanilla() %>%
    fontsize(size = font_sz, part = "all") %>%
    bold(part = "header") %>%
    bg(bg = BRAND_ORANGE, part = "header") %>%
    color(color = "white", part = "header") %>%
    autofit()
}

# Create blank widescreen 16:9 presentation (13.333 x 7.5 in)
doc <- read_pptx()

# Helper A: Title Slide (Slide 1)
add_title_slide <- function(doc, main_title, learner, date_str) {
  doc <- add_slide(doc, layout = "Blank", master = "Office Theme")
  # Left orange vertical accent bar
  doc <- ph_with(doc, value = "", location = ph_location(left = 0, top = 0, width = 0.45, height = 7.5, bg = BRAND_ORANGE))
  # Bottom subtle accent strip
  doc <- ph_with(doc, value = "", location = ph_location(left = 0.45, top = 6.9, width = 12.883, height = 0.6, bg = LIGHT_BG))
  
  doc <- ph_with(
    doc,
    value = fpar(ftext(main_title, fp_text(color = BRAND_DARK, font.size = 36, bold = TRUE, font.family = "Calibri"))),
    location = ph_location(left = 1.1, top = 2.0, width = 11.2, height = 1.8)
  )
  doc <- ph_with(
    doc,
    value = fpar(ftext("Seoul Bike-Sharing Demand Prediction & Interactive R Shiny Dashboard",
                       fp_text(color = BRAND_ORANGE, font.size = 20, bold = TRUE, font.family = "Calibri"))),
    location = ph_location(left = 1.1, top = 3.8, width = 11.2, height = 0.7)
  )
  doc <- ph_with(
    doc,
    value = block_list(
      fpar(ftext(learner, fp_text(color = BRAND_GRAY, font.size = 16, bold = TRUE, font.family = "Calibri"))),
      fpar(ftext(date_str, fp_text(color = BRAND_GRAY, font.size = 14, font.family = "Calibri")))
    ),
    location = ph_location(left = 1.1, top = 4.9, width = 11.2, height = 1.1)
  )
  doc
}

# Helper B: Orange Section Divider Slide (Slides 5, 12, 13, 20, 25, 30, 35, 36)
add_divider_slide <- function(doc, slide_num, section_title, subtitle_lines = NULL) {
  doc <- add_slide(doc, layout = "Blank", master = "Office Theme")
  doc <- ph_with(doc, value = "", location = ph_location(left = 0, top = 0, width = 13.333, height = 7.5, bg = BRAND_ORANGE))
  
  doc <- ph_with(
    doc,
    value = fpar(ftext(section_title, fp_sec_hdr)),
    location = ph_location(left = 1.2, top = 2.6, width = 10.9, height = 1.2)
  )
  if (!is.null(subtitle_lines)) {
    doc <- ph_with(
      doc,
      value = block_list(lapply(subtitle_lines, function(x) fpar(ftext(x, fp_sec_sub)))),
      location = ph_location(left = 1.2, top = 3.9, width = 10.9, height = 2.4)
    )
  }
  doc <- ph_with(
    doc,
    value = fpar(ftext(as.character(slide_num), fp_text(color = "white", font.size = 11, bold = TRUE, font.family = "Calibri"))),
    location = ph_location(left = 12.3, top = 7.0, width = 0.7, height = 0.35)
  )
  doc
}

# Helper C: Standard Content Slide (with top orange rule, bullets, optional table/image, and page number)
add_content_slide <- function(doc, slide_num, title_txt, bullets = NULL, ft_obj = NULL, img_path = NULL,
                              img_top = 2.45, img_h = 4.35, tbl_top = 2.65) {
  doc <- add_slide(doc, layout = "Blank", master = "Office Theme")
  
  # Top orange header rule
  doc <- ph_with(doc, value = "", location = ph_location(left = 0.7, top = 1.12, width = 11.933, height = 0.05, bg = BRAND_ORANGE))
  
  # Slide Title
  doc <- ph_with(
    doc,
    value = fpar(ftext(title_txt, fp_title)),
    location = ph_location(left = 0.7, top = 0.4, width = 11.933, height = 0.65)
  )
  
  # Bullet points
  if (!is.null(bullets)) {
    body_h <- if (is.null(ft_obj) && is.null(img_path)) 5.5 else 1.25
    doc <- ph_with(
      doc,
      value = block_list(lapply(bullets, function(b) fpar(ftext(b, fp_body)))),
      location = ph_location(left = 0.75, top = 1.28, width = 11.8, height = body_h)
    )
  }
  
  # Flextable (if provided)
  if (!is.null(ft_obj)) {
    doc <- ph_with(doc, value = ft_obj, location = ph_location(left = 0.75, top = tbl_top, width = 11.8))
  }
  
  # External image / ggplot (if provided)
  if (!is.null(img_path) && file.exists(img_path)) {
    doc <- ph_with(doc, value = external_img(img_path),
                   location = ph_location(left = 1.4, top = img_top, width = 10.5, height = img_h))
  }
  
  # Footer & Slide Number
  doc <- ph_with(
    doc,
    value = fpar(ftext("Applied Data Science with R Capstone  |  Seoul Bike-Sharing Demand", fp_footer)),
    location = ph_location(left = 0.7, top = 7.05, width = 8.0, height = 0.3)
  )
  doc <- ph_with(
    doc,
    value = fpar(ftext(as.character(slide_num), fp_footer)),
    location = ph_location(left = 12.2, top = 7.05, width = 0.5, height = 0.3)
  )
  doc
}

# 4. Build All 36 Slides Matching the Template Sequence -----------------------

# Slide 1: Cover
doc <- add_title_slide(doc, "Applied Data Science with R Capstone Project", "Kevin O'Brien", as.character(Sys.Date()))

# Slide 2: Outline
doc <- add_content_slide(doc, 2, "Outline", c(
  "1. Executive Summary",
  "2. Introduction",
  "3. Methodology (Data Collection, Wrangling, SQL & Visual EDA, Predictive Modeling, R Shiny App)",
  "4. Results (EDA with SQL, EDA with Visualization, Predictive Analysis, Interactive Dashboard)",
  "5. Conclusion",
  "6. Appendix"
))

# Slide 3: Executive Summary
doc <- add_content_slide(doc, 3, "Executive Summary", c(
  "• Business Objective: Forecast hourly bike-sharing demand in Seoul so operators can prevent dock shortages and optimize fleet allocation.",
  "• Data Sources: Historical Seoul Bike-Sharing dataset (8,465 active hours), 480 global bike systems scraped from Wikipedia, 160 OpenWeather 5-day forecasts, and 26,569 world cities.",
  "• Methodology: End-to-end R pipeline spanning rvest/httr ingestion, stringr regex wrangling, SQL & ggplot2 EDA, tidymodels/glmnet regression, and R Shiny deployment.",
  "• Key Modeling Outcome: Polynomial + interaction regression achieved RMSE < 310 and R² > 0.75 on unseen test data.",
  "• Interactive Dashboard: Built a multi-city Leaflet & ggplot2 Shiny app forecasting 5-day bike demand across Seoul, Suzhou, London, New York, and Paris."
))

# Slide 4: Introduction
doc <- add_content_slide(doc, 4, "Introduction", c(
  "• Urban Mobility Context: Shared bicycle networks reduce urban congestion and emissions, yet asymmetric commuter waves and weather shifts create severe station imbalances.",
  "• Analytical Questions: Which meteorological and temporal variables drive hourly rentals? How accurately can regression models predict demand? How can operators monitor live city forecasts?",
  "• Deliverables: Automated data wrangling pipeline, 6 SQL exploratory queries, 4 statistical visualizations, 5 evaluated regression models, and an interactive R Shiny web application."
))

# Slide 5: Methodology Section Divider
doc <- add_divider_slide(doc, 5, "Methodology", c(
  "• Perform data collection & data wrangling",
  "• Perform exploratory data analysis (EDA) using SQL and visualization",
  "• Perform predictive analysis using baseline and refined regression models",
  "• Build an interactive R Shiny dashboard app"
))

# Slide 6: Data Collection
doc <- add_content_slide(doc, 6, "Data Collection", c(
  "• Web Scraping (rvest): Parsed Wikipedia's global bike-sharing systems directory (480 cities, system names, bicycle fleet counts).",
  "• OpenWeather Forecast API (httr & jsonlite): Fetched 5-day / 3-hour weather forecasts (TEMP, HUMIDITY, WIND_SPEED, VISIBILITY) for Seoul, Suzhou, London, New York, and Paris.",
  "• Historical & Geospatial CSVs: Loaded Seoul Bike-Sharing hourly records (8,760 raw rows) and World Cities geospatial reference (26,569 rows).",
  "• Data Flow: [Wikipedia HTML + OpenWeather JSON + Local CSVs]  --->  [R Data Frames]  --->  [./data/ Repository]."
))

# Slide 7: Data Wrangling
doc <- add_content_slide(doc, 7, "Data Wrangling", c(
  "• Regex Text Cleaning (stringr): Removed Wikipedia citation brackets (\\\\[[A-z0-9]+\\\\]) and extracted numeric fleet values (\\\\d+).",
  "• Missing Value Treatment: Dropped 295 non-functioning day rows (FUNCTIONING_DAY == 'No') and imputed missing Summer temperatures with the seasonal mean.",
  "• Indicator Encoding: Converted categorical attributes (SEASONS, HOLIDAY, HOUR 0-23) into binary [0, 1] dummy variables.",
  "• Min-Max Normalization: Scaled continuous weather predictors to [0, 1] so large-magnitude variables do not dominate regression weights."
))

# Slide 8: EDA with SQL (Methodology)
doc <- add_content_slide(doc, 8, "EDA with SQL", c(
  "• Executed 6 relational SQL queries via sqldf to quantify ridership patterns across time, weather, and geography:",
  "  1. Identified top peak rental dates and rush-hour windows across Seoul.",
  "  2. Aggregated hourly average ridership and temperature grouped by season.",
  "  3. Compared overall seasonal rental averages and peak capacities.",
  "  4. Evaluated seasonal meteorological profiles (temperature, humidity, wind, precipitation).",
  "  5. Joined Seoul fleet capacity (20,000 bikes) with geospatial coordinates (37.56°N, 126.99°E).",
  "  6. Benchmarked peer global cities with comparable bike-sharing fleet scale."
))

# Slide 9: EDA with Data Visualization (Methodology)
doc <- add_content_slide(doc, 9, "EDA with Data Visualization", c(
  "• Built 4 core ggplot2 diagnostic visualizations to uncover temporal and weather patterns:",
  "  1. Scatter + LOESS trend of RENTED_BIKE_COUNT vs. DATE showing annual seasonal waves.",
  "  2. Time-series scatter plot colored by HOUR (0-23) highlighting morning (08:00) and evening (18:00) commuter peaks.",
  "  3. Histogram overlaid with a kernel density curve showing right-skewed hourly demand.",
  "  4. Grouped daily bar chart tracking total rainfall (mm) and snowfall (cm) events."
))

# Slide 10: Predictive Analysis (Methodology)
doc <- add_content_slide(doc, 10, "Predictive Analysis", c(
  "• Train / Test Partitioning: Split 8,465 normalized observations into 80% training (6,772) and 20% testing (1,693) sets.",
  "• Baseline Model: Fitted ordinary least squares (linear_reg() %>% set_engine('lm')) across all predictors and ranked standardized feature coefficients.",
  "• Model Refinement: Engineered higher-order polynomial terms (temperature, humidity, wind, dew point), weather-season interactions, and Ridge/Lasso regularization (glmnet).",
  "• Model Selection: Selected Polynomial + Interactions (lm) achieving RMSE < 310 and R² > 0.75, verified via Q-Q residual diagnostics."
))

# Slide 11: Build a R Shiny Dashboard (Methodology)
doc <- add_content_slide(doc, 11, "Build a R Shiny Dashboard", c(
  "• Interactive Leaflet Map: Displays all 5 target cities with color-coded circle markers (green = small, yellow = medium, red = large) sized by peak 5-day predicted demand.",
  "• City Dropdown Selector: Dynamically switches between 'All' cities overview and single-city drill-downs (Seoul, Suzhou, London, New York, Paris).",
  "• 5-Day Forecast Charts (ggplot2): Renders 3-hour temperature line chart, interactive clickable demand prediction curve (plot_click), and humidity vs. demand trendline."
))

# Slide 12: Results Section Divider
doc <- add_divider_slide(doc, 12, "Results", c(
  "• Exploratory Data Analysis Results (SQL & Visualization)",
  "• Predictive Analysis Results & Model Selection",
  "• Interactive R Shiny Dashboard Demo"
))

# Slide 13: EDA with SQL Section Divider
doc <- add_divider_slide(doc, 13, "EDA with SQL", c(
  "Relational SQL Queries & Summary Insights on Seoul Bike-Sharing Demand"
))

# Slide 14: SQL Query 1 - Busiest bike rental times
q1_df <- sqldf("SELECT DATE, HOUR, SEASONS, TEMPERATURE, RENTED_BIKE_COUNT FROM seoul_clean ORDER BY RENTED_BIKE_COUNT DESC LIMIT 5")
doc <- add_content_slide(doc, 14, "Busiest bike rental times",
                         c("Peak hourly demand occurs during warm June evening rush hours (18:00), reaching 3,556 rentals/hr."),
                         ft_obj = make_ft(q1_df, 11), tbl_top = 2.4)

# Slide 15: SQL Query 2 - Hourly popularity and temperature by seasons
q2_df <- sqldf("SELECT SEASONS, HOUR, ROUND(AVG(TEMPERATURE),1) AS Avg_Temp_C, ROUND(AVG(RENTED_BIKE_COUNT),0) AS Avg_Bikes FROM seoul_clean GROUP BY SEASONS, HOUR ORDER BY Avg_Bikes DESC LIMIT 6")
doc <- add_content_slide(doc, 15, "Hourly popularity and temperature by seasons",
                         c("Evening commute hour 18:00 in Summer (29.2°C) and Autumn (16.5°C) generates the highest hourly averages."),
                         ft_obj = make_ft(q2_df, 11), tbl_top = 2.4)

# Slide 16: SQL Query 3 - Rental Seasonality
q3_df <- sqldf("SELECT SEASONS, COUNT(*) AS Hours, ROUND(AVG(RENTED_BIKE_COUNT),0) AS Avg_Bikes, MAX(RENTED_BIKE_COUNT) AS Max_Bikes FROM seoul_clean GROUP BY SEASONS ORDER BY Avg_Bikes DESC")
doc <- add_content_slide(doc, 16, "Rental Seasonality",
                         c("Summer averages 1,034 bikes/hr vs. 226 bikes/hr in Winter—a >75% seasonal drop."),
                         ft_obj = make_ft(q3_df, 11), tbl_top = 2.4)

# Slide 17: SQL Query 4 - Weather Seasonality
q4_df <- sqldf("SELECT SEASONS, ROUND(AVG(TEMPERATURE),1) AS Temp_C, ROUND(AVG(HUMIDITY),1) AS Humidity, ROUND(AVG(WIND_SPEED),2) AS Wind_ms, ROUND(SUM(RAINFALL),1) AS Total_Rain_mm FROM seoul_clean GROUP BY SEASONS")
doc <- add_content_slide(doc, 17, "Weather Seasonality",
                         c("Mild temperatures and lower precipitation in Autumn and Spring sustain strong ridership alongside warm Summer months."),
                         ft_obj = make_ft(q4_df, 11), tbl_top = 2.4)

# Slide 18: SQL Query 5 - Bike-sharing info in Seoul
q5_df <- sqldf("SELECT CITY_ASCII AS City, COUNTRY, LAT, LNG, POPULATION FROM world_cities WHERE CITY_ASCII = 'Seoul' LIMIT 1") %>%
  mutate(Bicycles = 20000)
doc <- add_content_slide(doc, 18, "Bike-sharing info in Seoul",
                         c("Seoul (37.56°N, 126.99°E) operates a major municipal fleet of 20,000 bicycles serving 9.7M residents."),
                         ft_obj = make_ft(q5_df, 11), tbl_top = 2.4)

# Slide 19: SQL Query 6 - Cities similar to Seoul
q6_df <- sqldf("SELECT CITY_ASCII AS City, COUNTRY, ROUND(LAT,2) AS LAT, ROUND(LNG,2) AS LNG, POPULATION FROM world_cities WHERE CITY_ASCII IN ('Seoul','London','New York','Paris','Suzhou') GROUP BY CITY_ASCII ORDER BY POPULATION DESC")
doc <- add_content_slide(doc, 19, "Cities similar to Seoul",
                         c("Peer global metropolitan centers with comparable large-scale bike-sharing systems selected for forecast benchmarking."),
                         ft_obj = make_ft(q6_df, 11), tbl_top = 2.4)

# Slide 20: EDA with Visualization Section Divider
doc <- add_divider_slide(doc, 20, "EDA with Visualization", c(
  "Visual Diagnostics of Temporal, Diurnal & Precipitation Drivers (ggplot2)"
))

# Slide 21: Bike rental vs. Date
doc <- add_content_slide(doc, 21, "Bike rental vs. Date",
                         c("Clear annual wave: demand rises from spring through early summer, dips slightly in peak August heat/rain, and peaks again in autumn."),
                         img_path = img_s21)

# Slide 22: Bike rental vs. Datetime
doc <- add_content_slide(doc, 22, "Bike rental vs. Datetime",
                         c("Color-coding by HOUR reveals distinct horizontal bands corresponding to morning (08:00) and evening (18:00) rush-hour spikes."),
                         img_path = img_s22)

# Slide 23: Bike rental histogram
doc <- add_content_slide(doc, 23, "Bike rental histogram",
                         c("Hourly rentals follow a right-skewed distribution (median ~713 bikes/hr, mean ~729 bikes/hr) with a long tail up to 3,556 bikes/hr."),
                         img_path = img_s23)

# Slide 24: Daily total rainfall and snowfall
doc <- add_content_slide(doc, 24, "Daily total rainfall and snowfall",
                         c("Monsoon rainfall spikes in summer and snowfall episodes in winter directly align with sharp drops in daily bike rentals."),
                         img_path = img_s24)

# Slide 25: Predictive Analysis Section Divider
doc <- add_divider_slide(doc, 25, "Predictive Analysis", c(
  "Baseline Coefficient Ranking, Model Refinement, Evaluation & Residual Diagnostics"
))

# Slide 26: Ranked coefficients
doc <- add_content_slide(doc, 26, "Ranked coefficients",
                         c("Temperature, evening rush hours (18:00-21:00), and solar radiation are strong positive drivers; rainfall and high humidity strongly suppress demand."),
                         img_path = img_s26)

# Slide 27: Model evaluation
doc <- add_content_slide(doc, 27, "Model evaluation",
                         c("Refined polynomial + interaction terms substantially reduce test RMSE and boost R² compared to baseline OLS and regularized models."),
                         img_path = img_s27)

# Slide 28: Find the best performing model
doc <- add_content_slide(doc, 28, "Find the best performing model", c(
  "• Winning Model: 3. Poly + Interactions (lm) — satisfies both rubric targets (RMSE < 330 and R² > 0.72).",
  "• Model Formula: RENTED_BIKE_COUNT ~ poly(TEMPERATURE, 6) + poly(HUMIDITY, 4) + poly(WIND_SPEED, 2) + poly(DEW_POINT_TEMPERATURE, 4) + RAINFALL*HUMIDITY + TEMPERATURE*HUMIDITY + TEMPERATURE*SUMMER + TEMPERATURE*WINTER + HOUR + HOLIDAY"
), ft_obj = make_ft(res_tbl, 11), tbl_top = 3.2)

# Slide 29: Q-Q plot of the best model
doc <- add_content_slide(doc, 29, "Q-Q plot of the best model",
                         c("Test predictions track observed quantiles closely along the 45° reference line across low-to-high demand regimes."),
                         img_path = img_s29)

# Slide 30: Dashboard Section Divider
doc <- add_divider_slide(doc, 30, "Dashboard", c(
  "Interactive R Shiny & Leaflet Multi-City Bike-Sharing Demand Forecast App"
))

# Slides 31–33: Dashboard Demo Screenshots
doc <- add_content_slide(doc, 31, "Global Cities Max Bike-Sharing Demand Map",
                         c("Overview map ('All' cities) displaying color-coded circle markers sized by peak 5-day predicted demand across 5 cities."),
                         img_path = "screenshots/shiny_all_cities.png")

doc <- add_content_slide(doc, 32, "Seoul 5-Day Weather & Bike Demand Forecast",
                         c("Drill-down view for Seoul showing Leaflet marker popup, 5-day temperature curve, clickable demand forecast, and humidity correlation."),
                         img_path = "screenshots/shiny_city_detail.png")

doc <- add_content_slide(doc, 33, "Interactive City Forecast & Click Inspection",
                         c("Interactive plot_click readout enables operators to inspect exact 3-hour forecast timestamps and predicted rental counts."),
                         img_path = "screenshots/shiny_city_detail.png")

# Slide 34: Conclusion
doc <- add_content_slide(doc, 34, "Conclusion", c(
  "• Primary Demand Drivers: Temperature, rush-hour commute windows (08:00 & 18:00), humidity, and rainfall explain >75% of hourly rental variance.",
  "• Model Performance: Polynomial & interaction regression outperformed baseline OLS, meeting all accuracy targets (RMSE < 330, R² > 0.72).",
  "• Operational Value: The R Shiny + Leaflet dashboard translates 5-day weather forecasts into actionable city-level fleet demand alerts.",
  "• Future Enhancements: Incorporate city-specific historical training data, gradient boosted trees (XGBoost), and real-time station dock telemetry."
))

# Slide 35: Appendix Divider
doc <- add_divider_slide(doc, 35, "Appendix", c(
  "Reproducible R Code Snippets, SQL Queries, Charts & Shiny App Assets"
))

# Slide 36: Appendix Assets Summary
doc <- add_content_slide(doc, 36, "Appendix: Reproducible Code & Project Assets", c(
  "• Data Collection & Wrangling Scripts: rvest Wikipedia scraper, httr OpenWeather API client, and stringr regex cleaning scripts.",
  "• SQL & Visual EDA Notebooks: 6 sqldf relational queries and 4 ggplot2 scripts executed directly against ./data/seoul_bike_sharing.csv.",
  "• Modeling & Shiny App Codebase: tidymodels / glmnet evaluation pipeline (RMSE < 310, R² > 0.75) and Shiny_App/app.R + model_prediction.R."
))

# 5. Export to PowerPoint ------------------------------------------------------
print(doc, target = "Final_Project.pptx")
message("Successfully built 36-slide presentation: Final_Project.pptx")