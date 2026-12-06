library(tidyverse)

# Load the SpaceX dataset (uses local copy if available, otherwise downloads from IBM Cloud)
url <- "https://cf-courses-data.s3.us.cloud-object-storage.appdomain.cloud/IBM-DS0321EN-SkillsNetwork/datasets/dataset_part_1.csv"
df <- if (file.exists("data/dataset_part_1.csv")) {
  read_csv("data/dataset_part_1.csv", show_col_types = FALSE)
} else {
  read_csv(url, show_col_types = FALSE)
}

# Create binary Class column (1 = successful landing, 0 = unsuccessful/unattempted)
bad_outcomes <- c("False ASDS", "False Ocean", "False RTLS", "None ASDS", "None None")

df <- df %>%
  mutate(Class = if_else(Outcome %in% bad_outcomes, 0, 1))

# ------------------------------------------------------------------------------
# Question 1: How many launches came from CCAFS SLC 40?
# ------------------------------------------------------------------------------
q1 <- sum(df$LaunchSite == "CCAFS SLC 40")
cat("Q1 - Launches from CCAFS SLC 40:", q1, "\n")

# ------------------------------------------------------------------------------
# Question 2: What was the success rate?
# ------------------------------------------------------------------------------
q2 <- mean(df$Class)
cat("Q2 - Success rate: ", round(q2 * 100), "% (", round(q2, 4), ")\n", sep = "")

# ------------------------------------------------------------------------------
# Question 3: How many launches went to geosynchronous orbit (GEO)?
# ------------------------------------------------------------------------------
q3 <- sum(df$Orbit == "GEO")
cat("Q3 - Launches to Geosynchronous Orbit (GEO):", q3, "\n")

# Full Orbit breakdown (shows GEO = 1 vs. GTO = 27)
cat("\nFull Orbit Counts:\n")
print(df %>% count(Orbit, sort = TRUE))

# ------------------------------------------------------------------------------
# Question 4: How many mission outcomes were successfully landed to a drone ship?
# ------------------------------------------------------------------------------
q4 <- sum(df$Outcome == "True ASDS")
cat("\nQ4 - Successful drone ship landings (True ASDS):", q4, "\n")
