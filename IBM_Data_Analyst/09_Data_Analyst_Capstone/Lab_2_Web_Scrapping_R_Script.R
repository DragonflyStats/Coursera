# ==============================================================================
# Lab 2 (Jobs API): Extract Job Postings Data & Export to job-postings.xlsx
# ==============================================================================

library(jsonlite)
library(dplyr)
library(stringr)
library(writexl)
library(ggplot2)

# 1. Define URL and output file path
api_url <- "https://cf-courses-data.s3.us.cloud-object-storage.appdomain.cloud/IBM-DA0321EN-SkillsNetwork/labs/module%201/Accessing%20Data%20Using%20APIs/jobs.json"
output_dir <- "C:/Users/kilbi/Documents/GitHub/Data_Engineering/IBM_Data_Analyst/09_Data_Analyst_Capstone/Outputs"
output_file <- file.path(output_dir, "job-postings.xlsx")

if (!dir.exists(output_dir)) {
  dir.create(output_dir, recursive = TRUE)
}

# 2. Extract JSON data into an R data frame
jobs_df <- fromJSON(api_url)
glimpse(jobs_df)

# 3. Aggregate Job Postings by Location (Sheet 1)
locations <- c("Los Angeles", "New York", "San Francisco", "Washington DC", "Seattle", "Austin", "Detroit")

location_postings <- tibble(Location = locations) %>%
  rowwise() %>%
  mutate(
    Job_Postings = sum(tolower(jobs_df$Location) == tolower(Location), na.rm = TRUE)
  ) %>%
  ungroup() %>%
  arrange(desc(Job_Postings))

# 4. Aggregate Job Postings by Key Skills / Technology (Sheet 2)
skills <- c("C", "C#", "C++", "Java", "JavaScript", "Python", "Scala",
            "Oracle", "SQL Server", "MySQL Server", "PostgreSQL", "MongoDB")

# Split pipe-delimited Key Skills column per job row for exact skill matching
job_skills_list <- str_split(jobs_df$`Key Skills`, "\\|")

skill_postings <- tibble(Technology = skills) %>%
  rowwise() %>%
  mutate(
    Job_Postings = sum(sapply(job_skills_list, function(s) tolower(Technology) %in% tolower(str_trim(s))))
  ) %>%
  ungroup() %>%
  arrange(desc(Job_Postings))

# Print both extracted tables to verify
print(location_postings)
print(skill_postings)

# 5. Export both sheets into job-postings.xlsx
write_xlsx(
  list(
    "Job_Postings_By_Location" = location_postings,
    "Job_Postings_By_Skill"    = skill_postings
  ),
  path = output_file
)

cat("Successfully exported job-postings.xlsx to:", output_file, "\n")

# 6. Plot Slide 7 Descending Bar Chart (by Technology/Skill — swap to location_postings if preferred)
skill_postings %>%
  mutate(Technology = reorder(Technology, Job_Postings)) %>%
  ggplot(aes(x = Technology, y = Job_Postings)) +
  geom_col(fill = "#1f78b4") +
  geom_text(aes(label = scales::comma(Job_Postings)), hjust = -0.15, size = 3.5) +
  coord_flip() +
  scale_y_continuous(labels = scales::comma, expand = expansion(mult = c(0, 0.15))) +
  labs(
    title = "Number of Job Postings by Technology",
    x = NULL,
    y = "Number of Job Postings"
  ) +
  theme_minimal(base_size = 12)