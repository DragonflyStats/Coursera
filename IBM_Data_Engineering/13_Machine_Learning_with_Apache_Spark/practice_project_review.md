# Practice Project Review: Machine Learning with Apache Spark

**Course:** Machine Learning with Apache Spark  
**Project:** Car Mileage (`auto-mpg`) Regression Pipeline  
**Date:** December 23, 2026  

---

## Executive Summary

This document serves as a comprehensive review and reference guide for the **Practice Project** session. The project walks through building an end-to-end **regression machine learning pipeline** using **Apache Spark (PySpark MLlib)** on a modified version of the `auto-mpg` dataset (`mpg-raw.csv`).

The session covered all four phases of the assignment:
1. **Part 1: ETL (Extract, Transform, Load)** — Data ingestion, cleaning, and Parquet storage.
2. **Part 2: Machine Learning Pipeline Creation** — Feature engineering, scaling, and linear regression modeling.
3. **Part 3: Model Evaluation** — Computing regression performance metrics ($\text{MSE}$, $\text{MAE}$, $R^2$).
4. **Part 4: Model Persistence** — Saving, reloading, and validating the trained pipeline model.

---

## Session Walkthrough & Code Reference

### Part 1: ETL (Extract, Transform, Load)

In this phase, the raw car mileage dataset is loaded into a Spark DataFrame, explored, cleaned of duplicates and null values, transformed for schema compatibility, and saved in the columnar Parquet format.

* **Task 1 — Import Required Libraries**
  ```python
  from pyspark.sql import SparkSession
  from pyspark.ml import Pipeline
  from pyspark.ml.pipeline import PipelineModel
  from pyspark.ml.feature import VectorAssembler
  from pyspark.ml.regression import LinearRegression
  from pyspark.ml.feature import StringIndexer
  from pyspark.ml.feature import StandardScaler
  from pyspark.ml.evaluation import RegressionEvaluator
  ```

* **Task 2 — Create a Spark Session**
  ```python
  spark = SparkSession.builder.appName("Practise Project").getOrCreate()
  ```

* **Task 3 — Download and Load the CSV File**
  ```python
  !wget https://cf-courses-data.s3.us.cloud-object-storage.appdomain.cloud/IBMSkillsNetwork-BD0231EN-Coursera/datasets/mpg-raw.csv
  df = spark.read.csv("mpg-raw.csv", header=True, inferSchema=True)
  ```

* **Task 4 — Print Top 5 Rows**
  ```python
  df.show(5)
  ```

* **Task 5 — Count Cars by Origin**
  ```python
  df.groupBy("Origin").count().show()
  ```

* **Task 6 — Print Initial Row Count**
  ```python
  rowcount1 = df.count()
  print(rowcount1)
  ```

* **Task 7 — Drop Duplicate Rows**
  ```python
  df = df.dropDuplicates()
  ```

* **Task 8 — Print Row Count After Deduplication**
  ```python
  rowcount2 = df.count()
  print(rowcount2)
  ```

* **Task 9 — Drop Rows with Null Values**
  ```python
  df = df.dropna()
  ```

* **Task 10 — Print Row Count After Null Removal**
  ```python
  rowcount3 = df.count()
  print(rowcount3)
  ```

* **Task 11 — Rename Column `"Engine Disp"` to `"Engine_Disp"`**
  ```python
  df = df.withColumnRenamed("Engine Disp", "Engine_Disp")
  ```

* **Task 12 — Save Cleaned Data in Parquet Format**
  ```python
  df.write.parquet("mpg-cleaned.parquet")
  ```

---

### Part 2: Machine Learning Pipeline Creation

Using the cleaned Parquet dataset, a four-stage PySpark ML `Pipeline` is constructed to encode categorical variables, assemble numeric feature vectors, standardize features, and fit a `LinearRegression` model.

* **Task 1 — Load Cleaned Parquet Data**
  ```python
  df = spark.read.parquet("mpg-cleaned.parquet")
  rowcount4 = df.count()
  df.show(5)
  df.printSchema()
  ```

* **Task 2 — Define `StringIndexer` Stage**
  Converts the categorical `"Origin"` column into numerical indices (`"OriginIndex"`).
  ```python
  indexer = StringIndexer(inputCol="Origin", outputCol="OriginIndex")
  ```

* **Task 3 — Define `VectorAssembler` Stage**
  Combines the six numerical predictors into a single vector column named `"features"`.
  ```python
  assembler = VectorAssembler(
      inputCols=['Cylinders', 'Engine_Disp', 'Horsepower', 'Weight', 'Accelerate', 'Year'],
      outputCol="features"
  )
  ```

* **Task 4 — Define `StandardScaler` Stage**
  Standardizes the feature vector into `"scaledFeatures"`.
  ```python
  scaler = StandardScaler(inputCol="features", outputCol="scaledFeatures")
  ```

* **Task 5 — Define `LinearRegression` Stage**
  Predicts continuous `"MPG"` using `"scaledFeatures"`.
  ```python
  lr = LinearRegression(featuresCol="scaledFeatures", labelCol="MPG")
  ```

* **Task 6 — Build the Pipeline**
  ```python
  pipeline = Pipeline(stages=[indexer, assembler, scaler, lr])
  ```

* **Task 7 — Split Data into Training and Testing Sets (70:30)**
  ```python
  (trainingData, testingData) = df.randomSplit([0.7, 0.3], seed=42)
  ```

* **Task 8 — Fit the Pipeline**
  ```python
  pipelineModel = pipeline.fit(trainingData)
  ```

---

### Part 3: Model Evaluation

The fitted pipeline model is evaluated against the held-out testing data using `RegressionEvaluator` across three standard regression metrics:

* **Mean Squared Error ($\text{MSE}$):** Average of the squared differences between predicted and actual values.
* **Mean Absolute Error ($\text{MAE}$):** Average of the absolute differences between predicted and actual values.
* **Coefficient of Determination ($R^2$):** Proportion of variance in `"MPG"` explained by the model.

* **Task 1 — Generate Predictions**
  ```python
  predictions = pipelineModel.transform(testingData)
  ```

* **Task 2 — Evaluate $\text{MSE}$**
  ```python
  evaluator = RegressionEvaluator(predictionCol="prediction", labelCol="MPG", metricName="mse")
  mse = evaluator.evaluate(predictions)
  print(mse)
  ```

* **Task 3 — Evaluate $\text{MAE}$**
  ```python
  evaluator = RegressionEvaluator(predictionCol="prediction", labelCol="MPG", metricName="mae")
  mae = evaluator.evaluate(predictions)
  print(mae)
  ```

* **Task 4 — Evaluate $R^2$**
  ```python
  evaluator = RegressionEvaluator(predictionCol="prediction", labelCol="MPG", metricName="r2")
  r2 = evaluator.evaluate(predictions)
  print(r2)
  ```

---

### Part 4: Model Persistence

To prepare the trained pipeline for production deployment, the entire pipeline model (including all preprocessing transformers and the fitted linear regression model) is persisted to disk, reloaded, and verified on the test set.

* **Task 1 — Save the Pipeline Model**
  ```python
  pipelineModel.write().save("Practice_Project")
  ```

* **Task 2 — Load the Saved Pipeline Model**
  ```python
  loadedPipelineModel = PipelineModel.load("Practice_Project")
  ```

* **Task 3 — Make Predictions with the Loaded Model**
  ```python
  predictions = loadedPipelineModel.transform(testingData)
  ```

* **Task 4 — Inspect Predictions**
  ```python
  predictions.select("MPG", "prediction").show()
  ```

* **Task 5 — Stop the Spark Session**
  ```python
  spark.stop()
  ```

---

## Key Takeaways

1. **Parquet Efficiency:** Saving cleaned data to Parquet (`mpg-cleaned.parquet`) preserves schema information and enables faster columnar reads during model training.
2. **Pipeline Encapsulation:** Bundling `StringIndexer`, `VectorAssembler`, `StandardScaler`, and `LinearRegression` into a single `Pipeline` prevents data leakage and guarantees identical transformations during training and inference.
3. **Reproducibility:** Using a fixed random seed (`seed=42`) in `randomSplit([0.7, 0.3], seed=42)` ensures consistent train/test splits and reproducible evaluation metrics.
4. **Production Readiness:** Persisting the `PipelineModel` with `.write().save()` and reloading it with `PipelineModel.load()` allows seamless deployment without retraining.