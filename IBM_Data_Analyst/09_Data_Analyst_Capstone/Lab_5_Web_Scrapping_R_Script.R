# ==============================================================================
# Web Scraping Lab: Extract Programming Languages & Average Annual Salaries
# ==============================================================================

# 1. Load required libraries (install rvest/tidyverse first if not installed)
library(rvest)
library(dplyr)
library(readr)

# 2. Define the target URL and output directory/file path
url <- "https://cf-courses-data.s3.us.cloud-object-storage.appdomain.cloud/IBM-DA0321EN-SkillsNetwork/labs/datasets/Programming_Languages.html"
output_dir <- "C:/Users/kilbi/Documents/GitHub/Data_Engineering/IBM_Data_Analyst/09_Data_Analyst_Capstone/Outputs"
output_file <- file.path(output_dir, "popular-languages.csv")

# Create the output folder if it does not already exist
if (!dir.exists(output_dir)) {
  dir.create(output_dir, recursive = TRUE)
}

# 3. Download and parse the HTML webpage
webpage <- read_html(url)

# 4. Extract the HTML table (header = TRUE uses row 1 as column names)
raw_table <- webpage %>%
  html_node("table") %>%
  html_table(header = TRUE)

# 5. Select only the Language name and Average Annual Salary columns
popular_languages <- raw_table %>%
  select(Language, `Average Annual Salary`)

# Print extracted rows to verify
print(popular_languages)

# 6. Export the scraped data to popular-languages.csv
write_csv(popular_languages, output_file)

cat("Successfully saved scraped data to:", output_file, "\n")