# ==============================================================================
# Collect, Clean, and Prepare All 4 Capstone Data Sources as Local CSVs
# ==============================================================================

library(tidyverse)

# 1. Verify working directory & create ./data/ folder inside it
setwd("C:/Users/kilbi/Documents/GitHub/Data_Engineering/IBM_Data_Analyst_R_Excel/09_Data_Capstone_Project")
data_dir <- "data"
if (!dir.exists(data_dir)) {
  dir.create(data_dir, recursive = TRUE)
}

# 2. Download the 4 raw datasets from IBM Cloud Object Storage into ./data/
base_url <- "https://cf-courses-data.s3.us.cloud-object-storage.appdomain.cloud/IBMDeveloperSkillsNetwork-RP0321EN-SkillsNetwork/labs/datasets"

raw_files <- c(
  "raw_bike_sharing_systems.csv",
  "raw_cities_weather_forecast.csv",
  "raw_worldcities.csv",
  "raw_seoul_bike_sharing.csv"
)

for (file_name in raw_files) {
  dest_path <- file.path(data_dir, file_name)
  download.file(
    url      = paste0(base_url, "/", file_name),
    destfile = dest_path,
    mode     = "wb",
    quiet    = TRUE
  )
  
  # Standardize all column headers to UPPERCASE with underscores
  df <- read_csv(dest_path, show_col_types = FALSE)
  names(df) <- toupper(names(df))
  names(df) <- str_replace_all(names(df), " ", "_")
  write_csv(df, dest_path)
}

# 3. Prepare Source 1: bike_sharing_systems.csv (regex cleanup)
bike_sharing_systems <- read_csv(file.path(data_dir, "raw_bike_sharing_systems.csv"), show_col_types = FALSE) %>%
  select(COUNTRY, CITY, SYSTEM, BICYCLES) %>%
  mutate(
    CITY     = str_replace_all(CITY, "\\[[A-z0-9]+\\]", "") %>% str_trim(),
    SYSTEM   = str_replace_all(SYSTEM, "\\[[A-z0-9]+\\]", "") %>% str_trim(),
    BICYCLES = str_extract(BICYCLES, "\\d+") %>% as.numeric()
  )
write_csv(bike_sharing_systems, file.path(data_dir, "bike_sharing_systems.csv"))

# 4. Prepare Source 2: seoul_bike_sharing.csv (drop NA counts + impute Summer temp)
seoul_raw <- read_csv(file.path(data_dir, "raw_seoul_bike_sharing.csv"), show_col_types = FALSE) %>%
  drop_na(RENTED_BIKE_COUNT)

summer_mean_temp <- seoul_raw %>%
  filter(SEASONS == "Summer") %>%
  summarize(m = mean(TEMPERATURE, na.rm = TRUE)) %>%
  pull(m)

seoul_bike_sharing <- seoul_raw %>%
  mutate(TEMPERATURE = replace_na(TEMPERATURE, summer_mean_temp))
write_csv(seoul_bike_sharing, file.path(data_dir, "seoul_bike_sharing.csv"))

# 5. Prepare Source 3 & 4: cities_weather_forecast.csv & world_cities.csv
file.copy(file.path(data_dir, "raw_cities_weather_forecast.csv"), file.path(data_dir, "cities_weather_forecast.csv"), overwrite = TRUE)
file.copy(file.path(data_dir, "raw_worldcities.csv"), file.path(data_dir, "world_cities.csv"), overwrite = TRUE)

# 6. Prepare Dummy-Encoded & Min-Max Normalized Seoul CSVs for Modeling
seoul_converted <- seoul_bike_sharing %>%
  mutate(HOUR = as.character(HOUR)) %>%
  mutate(dummy = 1) %>%
  pivot_wider(names_from = SEASONS, values_from = dummy, values_fill = 0) %>%
  mutate(dummy = 1) %>%
  pivot_wider(names_from = HOLIDAY, values_from = dummy, values_fill = 0) %>%
  mutate(dummy = 1) %>%
  pivot_wider(names_from = HOUR, values_from = dummy, values_fill = 0)

names(seoul_converted) <- toupper(names(seoul_converted))
names(seoul_converted) <- str_replace_all(names(seoul_converted), " ", "_")
write_csv(seoul_converted, file.path(data_dir, "seoul_bike_sharing_converted.csv"))

min_max_norm <- function(x) {
  (x - min(x, na.rm = TRUE)) / (max(x, na.rm = TRUE) - min(x, na.rm = TRUE))
}

num_cols <- c(
  "RENTED_BIKE_COUNT", "TEMPERATURE", "HUMIDITY", "WIND_SPEED",
  "VISIBILITY", "DEW_POINT_TEMPERATURE", "SOLAR_RADIATION",
  "RAINFALL", "SNOWFALL"
)

seoul_normalized <- seoul_converted %>%
  mutate(across(all_of(num_cols), min_max_norm))
write_csv(seoul_normalized, file.path(data_dir, "seoul_bike_sharing_converted_normalized.csv"))

# 7. Verify all CSVs exist in ./data/
cat("All CSV files created in:", file.path(getwd(), data_dir), "\n")
print(list.files(data_dir))