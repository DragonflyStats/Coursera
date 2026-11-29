### Project Overview & Business Context

This project is an end-to-end statistical modeling and machine learning pipeline built in **R** using the **Tidyverse** and **Tidymodels** ecosystems. Framed around a real-world meteorological and aviation operations scenario, the objective is to analyze historical hourly weather observations collected by the National Oceanic and Atmospheric Administration (NOAA) station at **John F. Kennedy International Airport (JFK)** in Queens, New York, and build a predictive regression model for hourly precipitation (`precip`). For aviation stakeholders, understanding how atmospheric conditions drive rainfall and snow is critical for anticipating weather-related flight delays and airport operational disruptions.

---

### Dataset Structure & Target Variables

While the full historical NOAA JFK dataset spans 114,546 hourly observations, this project utilizes a representative sample (`jfk_weather_sample.csv`) containing **5,727 rows** (approximately 5% of the full archive) across **9 climatological columns**. From those columns, the analysis isolates five core meteorological variables:

* **`HOURLYPrecip` (renamed `precip` — Target Variable):** Accumulated precipitation in inches over the preceding hour, recorded to the nearest hundredth of an inch.
* **`HOURLYRelativeHumidity` (renamed `relative_humidity`):** Relative humidity measured to the nearest whole percentage.
* **`HOURLYDRYBULBTEMPF` (renamed `dry_bulb_temp_f`):** Standard ambient air temperature measured in whole degrees Fahrenheit.
* **`HOURLYWindSpeed` (renamed `wind_speed`):** Observed wind speed measured in miles per hour (mph).
* **`HOURLYStationPressure` (renamed `station_pressure`):** Atmospheric pressure observed at the station level in inches of Mercury (in Hg).

---

### End-to-End Analytical Workflow

The project follows a structured 10-stage data science workflow:

1. **Environment Setup & Data Ingestion (Sections 0–2):** Loads core modeling and wrangling packages (`tidyverse`, `tidymodels`, `rlang`), downloads the compressed `.tar.gz` NOAA archive programmatically, extracts `jfk_weather_sample.csv`, and ingests it into a tibble.
2. **Feature Selection & String Cleaning (Sections 3–4):** Subsets the five key meteorological columns and audits `HOURLYPrecip`. Because raw NOAA logs mix numeric readings with text indicators—specifically `"T"` for trace precipitation and a trailing `"s"` denoting snowfall (e.g., `"0.02s"`)—regular expressions (`str_replace()` and `str_remove()`) are applied to convert `"T"` to `"0.0"` and strip trailing `"s"` characters.
3. **Type Coercion, Missing Data Handling & Standardization (Sections 5–6):** Coerces `HOURLYPrecip` from character (`<chr>`) to double-precision numeric (`<dbl>`), removes incomplete `NA` observations to prevent downstream mathematical errors in polynomial transformations, and renames all fields to clean `snake_case` identifiers.
4. **Train/Test Partitioning & Exploratory Data Analysis (Section 7):** Applies a reproducible 80/20 random split (`set.seed(1234)`), strictly isolating the 20% testing set to prevent data leakage. Histograms and summary distributions of the training set reveal that `precip` is heavily right-skewed (dominated by zero-precipitation hours), while `relative_humidity` exhibits a positive, non-linear upward trend with rainfall as humidity approaches 100%.
5. **Baseline Simple Linear Regression (Section 8):** Fits four individual baseline linear models (`precip ~ predictor`) and visualizes each relationship with scatter plots and fitted regression lines, establishing that single predictors alone have weak linear explanatory power.
6. **Model Improvement & Hyperparameter Tuning (Section 9):** Expands beyond single-variable baselines by engineering three enhanced `tidymodels` workflows:
* **Multiple Linear Regression (MLR):** Combines all four atmospheric predictors simultaneously (`relative_humidity`, `dry_bulb_temp_f`, `wind_speed`, and `station_pressure`).
* **Polynomial Regression:** Introduces non-linear quadratic terms (`step_poly(relative_humidity, degree = 2)`) alongside feature normalization (`step_normalize()`) to capture the sharp rise in precipitation at high humidity levels.
* **Regularized Ridge Regression (`glmnet`):** Applies an L2 penalty (`mixture = 0`) over normalized polynomial features, tuning the penalty hyperparameter ($\lambda$) via 5-fold cross-validation (`vfold_cv()` and `tune_grid()`) to curb multicollinearity and overfitting.


7. **Model Evaluation & Selection (Section 10):** Evaluates all candidate models against the held-out testing set using **Root Mean Squared Error (RMSE)** and **$R^2$**, compiling training and testing metrics into a unified comparison table (`comparison_df`) to select the architecture that minimizes out-of-sample prediction error.
