# Final Project Assessment: Machine Learning with Apache Spark (NASA Airfoil Self-Noise Prediction)

This assessment covers the end-to-end tasks from the **IBM Machine Learning with Apache Spark Final Project**, encompassing ETL data cleaning, Parquet storage, ML pipeline construction (`VectorAssembler`, `StandardScaler`, `LinearRegression`), regression model evaluation metrics (`MSE`, `MAE`, $R^2$), model persistence, and coefficient analysis.

---

### Summary of Correct Answers

* **Question 1:** **C** — 1522


* **Question 2:** **B** — 1503


* **Question 3:** **C** — 1499


* **Question 4:** **A** — `SoundLevelDecibels`


* **Question 5:** **A** — `NASA_airfoil_noise_cleaned.parquet`


* **Question 6:** **B** — 1499


* **Question 7:** **A** — `VectorAssembler`


* **Question 8:** **C** — `StandardScaler`


* **Question 9:** **B** — `LinearRegression`


* **Question 10:** **A** — `SoundLevelDecibels`


* **Question 11:** **C** — 24.19


* **Question 12:** **B** — 3.86


* **Question 13:** **D** — 0.51


* **Question 14:** **A** — 132.93


* **Question 15:** **B** — 3


* **Question 16:** **A** — -3.974


* **Question 17:** **C** — -2.3077


* **Question 18:** **B** — -3.2911


* **Question 19:** **A** — 1.4681


* **Question 20:** **D** — -2.0418



---

### Question 1

The raw NASA Airfoil dataset starts with an initial count of 1522 records before any data cleaning operations are performed.

**How many rows are present in the data set (`NASA_airfoil_noise_raw.csv`)?**

* **A.** 1503
* **B.** 1499
* **C.** **1522** *(Correct)*


* **D.** 1600

---

### Question 2

Executing `df.dropDuplicates()` removes 19 duplicate rows from the initial 1522 records, leaving 1503 distinct rows.

**How many rows are present in the data set after the duplicate rows are dropped?**

* **A.** 1522
* **B.** **1503** *(Correct)*


* **C.** 1499
* **D.** 1450

---

### Question 3

Executing `df.dropna()` removes an additional 4 rows containing null values from the 1503 remaining rows, leaving 1499 clean records.

**How many rows are present in the data set after the duplicate rows and rows with null values are dropped?**

* **A.** 1522
* **B.** 1503
* **C.** **1499** *(Correct)*


* **D.** 1400

---

### Question 4

In Task 11 of Part 1, the target variable column `SoundLevel` is renamed to `SoundLevelDecibels` using `.withColumnRenamed("SoundLevel", "SoundLevelDecibels")`.

**What is the new column name of the old column `SoundLevel`?**

* **A.** **`SoundLevelDecibels`** *(Correct)*


* **B.** `SoundLevel_dB`
* **C.** `SoundLevel`
* **D.** `DecibelLevel`

---

### Question 5

The cleaned DataFrame is saved to disk in Parquet columnar format under the filename `NASA_airfoil_noise_cleaned.parquet`.

**What is the name of the parquet file that was created after dropping duplicates and null row removal?**

* **A.** **`NASA_airfoil_noise_cleaned.parquet`** *(Correct)*


* **B.** `NASA_airfoil_noise_raw.parquet`
* **C.** `airfoil_cleaned.parquet`
* **D.** `cleaned_dataset.parquet`

---

### Question 6

Reloading the cleaned parquet file into a Spark DataFrame (`rowcount4 = df.count()`) verifies that 1499 rows are preserved.

**How many rows are present in the cleaned parquet data set?**

* **A.** 1522
* **B.** **1499** *(Correct)*


* **C.** 1503
* **D.** 1400

---

### Question 7

The first stage of the machine learning pipeline uses `VectorAssembler` to combine input features into a single `features` column.

**What is the first stage of the machine learning pipeline?**

* **A.** **`VectorAssembler`** *(Correct)*


* **B.** `StringIndexer`
* **C.** `StandardScaler`
* **D.** `LinearRegression`

---

### Question 8

The second stage of the pipeline uses `StandardScaler` to scale the `features` vector into `scaledFeatures`.

**What is the second stage of the machine learning pipeline?**

* **A.** `VectorAssembler`
* **B.** `StringIndexer`
* **C.** **`StandardScaler`** *(Correct)*


* **D.** `LinearRegression`

---

### Question 9

The third stage of the pipeline fits a `LinearRegression` model using `scaledFeatures` to predict the target.

**What is the Third stage of the machine learning pipeline?**

* **A.** `VectorAssembler`
* **B.** **`LinearRegression`** *(Correct)*


* **C.** `StandardScaler`
* **D.** `DecisionTreeRegressor`

---

### Question 10

The linear regression estimator is configured with `featuresCol="scaledFeatures"` and `labelCol="SoundLevelDecibels"`.

**What is the name of the column mentioned as `labelcol` in the LinearRegression stage of the pipeline?**

* **A.** **`SoundLevelDecibels`** *(Correct)*


* **B.** `SoundLevel`
* **C.** `features`
* **D.** `scaledFeatures`

---

### Question 11

Evaluating the predictions using `RegressionEvaluator(metricName="mse")` yields a Mean Squared Error of approximately 24.19.

**What is the value of the metric Mean Squared Error?**

* **A.** 3.86


* **B.** 0.51


* **C.** **24.19** *(Correct)*


* **D.** 132.93



---

### Question 12

Evaluating predictions with `metricName="mae"` yields a Mean Absolute Error of approximately 3.86.

**What is the value of the metric Mean Absolute Error?**

* **A.** 24.19


* **B.** **3.86** *(Correct)*


* **C.** 0.51


* **D.** 1.25



---

### Question 13

Evaluating predictions with `metricName="r2"` yields an $R^2$ score of approximately 0.51.

**What is the value of the metric R Squared?**

* **A.** 0.85
* **B.** 0.24
* **C.** 0.99
* **D.** **0.51** *(Correct)*



---

### Question 14

Inspecting the fitted linear regression model (`lrModel.intercept`) gives an intercept value of 132.93.

**What is the value of the Intercept?**

* **A.** **132.93** *(Correct)*


* **B.** 24.19


* **C.** 3.86


* **D.** 0.51



---

### Question 15

The pipeline model consists of 3 distinct stages: `VectorAssembler`, `StandardScaler`, and `LinearRegression`.

**How many stages are there in the pipeline model?**

* **A.** 2
* **B.** **3** *(Correct)*


* **C.** 4
* **D.** 5

---

### Question 16

Extracting model coefficients yields `-3.974` for `Frequency`.

**What is the coefficient for Frequency?**

* **A.** **-3.974** *(Correct)*


* **B.** -2.3077


* **C.** -3.2911


* **D.** 1.4681



---

### Question 17

Extracting model coefficients yields `-2.3077` for `AngleOfAttack`.

**What is the coefficient for AngleOfAttack?**

* **A.** -3.974


* **B.** -3.2911


* **C.** **-2.3077** *(Correct)*


* **D.** -2.0418



---

### Question 18

Extracting model coefficients yields `-3.2911` for `ChordLength`.

**What is the coefficient for ChordLength?**

* **A.** -2.3077


* **B.** **-3.2911** *(Correct)*


* **C.** 1.4681


* **D.** -3.974



---

### Question 19

Extracting model coefficients yields `1.4681` for `FreeStreamVelocity`.

**What is the coefficient for FreeStreamVelocity?**

* **A.** **1.4681** *(Correct)*


* **B.** -2.0418


* **C.** -3.2911


* **D.** -3.974



---

### Question 20

Extracting model coefficients yields `-2.0418` for `SuctionSideDisplacement`.

**What is the coefficient for SuctionSideDisplacement?**

* **A.** 1.4681


* **B.** -2.3077


* **C.** -3.974


* **D.** **-2.0418** *(Correct)*



---

