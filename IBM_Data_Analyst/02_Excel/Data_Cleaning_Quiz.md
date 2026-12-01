Here is the complete, revised R script incorporating the exact spelling corrections (`recode()`) and automated validation checks so you can run it end-to-end and generate a clean `Montgomery_Fleet_Equipment_Inventory_FA_PART_1_END.XLSX` file.

### Complete Revised R Script (`Part 1 Data Cleaning`)

```r
# ==============================================================================
# Montgomery Fleet Equipment Inventory - Part 1 Data Cleaning in R (Revised)
# ==============================================================================

library(tidyverse)
library(openxlsx)
library(hunspell)

# 1. Define File Paths
data_dir    <- file.path("C:", "Users", "Obrien_K", "Desktop", "Other", "RSTATS")
input_file  <- file.path(data_dir, "Montgomery_Fleet_Equipment_Inventory_FA_PART_1_START.CSV")
output_file <- file.path(data_dir, "Montgomery_Fleet_Equipment_Inventory_FA_PART_1_END.XLSX")

# Verify input file exists before proceeding
stopifnot("Input CSV file not found at specified path." = file.exists(input_file))

# 2. Read Raw CSV (keep original column names intact for grading compatibility)
fleet_raw <- read_csv(input_file, show_col_types = FALSE)

cat("--- Initial Dataset Dimensions ---\n")
cat("Rows:", nrow(fleet_raw), "| Columns:", ncol(fleet_raw), "\n\n")

# 3. Step 3: Remove Empty Rows (rows where all columns are NA or blank)
fleet_clean <- fleet_raw %>%
  filter(!if_all(everything(), ~ is.na(.) | str_trim(as.character(.)) == ""))

# 4. Step 6: Remove Double-Spaces & Trim Leading/Trailing Whitespace
fleet_clean <- fleet_clean %>%
  mutate(across(where(is.character), str_squish))

# 5. Step 7: Combine Split Department Columns into One `Department` Column
col1_name <- names(fleet_clean)[1]
col2_name <- names(fleet_clean)[2]

fleet_clean <- fleet_clean %>%
  mutate(
    Department = str_squish(paste(
      coalesce(.data[[col1_name]], ""),
      coalesce(.data[[col2_name]], "")
    ))
  ) %>%
  # Remove the two original split columns and place `Department` first
  select(-all_of(c(col1_name, col2_name))) %>%
  relocate(Department, .before = 1)

# 6. Step 5: Fix Spelling Mistakes in `Department`
fleet_clean <- fleet_clean %>%
  mutate(
    Department = recode(
      Department,
      "Correction and Rehabilltation" = "Correction and Rehabilitation",
      "Enviromnental Protection"      = "Environmental Protection",
      "Fire and Recsue"               = "Fire and Rescue",
      "General Servcies"              = "General Services",
      "Health and Human Servcies"     = "Health and Human Services"
    )
  )

# Defensive Check: Verify all Department names match the official assignment list
valid_departments <- c(
  "Board of Elections",
  "Circuit Court",
  "Community Engagement Cluster",
  "Community Use of Public Facilities",
  "Consumer Protection",
  "Correction and Rehabilitation",
  "County Executives Office",
  "Economic Development",
  "Environmental Protection",
  "Finance",
  "Fire and Rescue",
  "General Services",
  "Health and Human Services"
)

unmatched_depts <- setdiff(unique(fleet_clean$Department), valid_departments)
if (length(unmatched_depts) > 0) {
  stop("CRITICAL ERROR: Unmatched Department values remain: ", paste(unmatched_depts, collapse = ", "))
} else {
  message("CHECK PASSED: All Department names match the official list 100%.")
}

# Optional diagnostic check for any remaining flagged words across character columns
cat("\n--- Post-Fix Spell Check Diagnostic ---\n")
char_cols <- names(fleet_clean)[sapply(fleet_clean, is.character)]
for (col in char_cols) {
  unique_vals <- unique(na.omit(fleet_clean[[col]]))
  bad_words   <- unique(unlist(hunspell(unique_vals)))
  if (length(bad_words) > 0) {
    cat(sprintf("Column '%s' remaining flagged tokens: %s\n", col, paste(bad_words, collapse = ", ")))
  }
}

# 7. Step 4: Remove Duplicate Records (run after text & spelling standardization)
rows_before_dedup <- nrow(fleet_clean)
fleet_clean <- fleet_clean %>% distinct()

cat("\n--- Final Dataset Summary ---\n")
cat("Duplicate rows removed:", rows_before_dedup - nrow(fleet_clean), "\n")
cat("Final cleaned row count:", nrow(fleet_clean), "\n")
cat("Total Equipment Count:  ", sum(fleet_clean$`Equipment Count`, na.rm = TRUE), "\n\n")

# 8. Steps 1, 2 & 8: Export to .XLSX with Auto-Adjusted Column Widths
wb <- createWorkbook()
addWorksheet(wb, "Fleet Inventory")
writeData(wb, sheet = "Fleet Inventory", x = fleet_clean)

# Auto-fit all column widths so no data is truncated
setColWidths(wb, sheet = "Fleet Inventory", cols = 1:ncol(fleet_clean), widths = "auto")

saveWorkbook(wb, file = output_file, overwrite = TRUE)
message("SUCCESS: Saved fully cleaned Excel workbook to: ", output_file)

```

### Summary of Revisions

* **Exact Spelling Fixes (`Step 5`):** Added `recode()` to fix all 5 misspelled department names (`Correction and Rehabilltation`, `Enviromnental Protection`, `Fire and Recsue`, `General Servcies`, and `Health and Human Servcies`) before deduplication.
* **Strict Validation (`stopifnot`):** Added defensive checks confirming the input CSV exists and halting execution if any department name deviates from the 13 official department names.
* **Order of Operations:** Runs `distinct()` *after* whitespace squishing, column merging, and spelling fixes so hidden duplicates are caught properly.
