
# Module 02 Syllabus: Machine Learning with Apache Spark

## Module Overview

* This course provides a comprehensive introduction to building end-to-end Machine Learning pipelines using Apache Spark and PySpark. 
* Students learn data engineering practices for ETL, data processing, machine learning models (supervised and unsupervised), pipeline creation, model evaluation, and cluster monitoring.

---

## Component 1: Introduction to Apache Spark & Spark Operations

### 1.1 Spark Session & Cluster Operations

* Understanding Spark architecture and cluster components.


* Creating and managing entry points via `SparkSession` syntax (`SparkSession.builder.appName("...").getOrCreate()`).


* Roles and responsibilities in Spark cluster monitoring: monitoring health, resource management, and cluster optimization.


* Understanding in-memory data processing, RDDs, and DataFrames to reduce disk I/O costs.



### 1.2 Spark DataFrame Data Manipulation

* Loading data from multiple file formats (CSV, Parquet, JSON).


* Inspecting schemas, showing DataFrame rows (`.show()`), and selecting specific columns (`.select(["col1", "col2"])`).


* Performing aggregate functions and groupings (`.groupBy()`, `.count()`).



---

## Component 2: Data Engineering & ETL Operations

### 2.1 Data Cleaning & Preprocessing

* Identifying and handling missing values (`.dropna()`).


* De-duplicating records in large datasets (`.dropDuplicates()`).


* Column transformations, casting data types, and column renaming (`.withColumnRenamed()`).


* Exporting cleaned data into optimized Parquet columnar format.



### 2.2 Data Partitioning & Splitting

* Splitting datasets into training and testing subsets using `.randomSplit([weights], seed)`.


* Proper split proportion syntax (e.g., `[0.6, 0.4]` or `[0.7, 0.3]` assigned to `(trainingData, testingData)`).



---

## Component 3: Machine Learning Pipelines with PySpark MLlib

### 3.1 Feature Engineering & Pipeline Transformers

* **Encoding Categorical Data**: Converting string variables to numerical indices using `StringIndexer`.


* **Vector Assembly**: Combining multiple numerical feature columns into a single vector column using `VectorAssembler`.


* **Feature Scaling**: Normalizing features with `StandardScaler` to improve algorithm performance.



### 3.2 Building & Executing ML Pipelines

* Constructing multi-stage workflows with `Pipeline(stages=[...])`.


* Fitting pipelines on training data (`pipeline.fit()`) and transforming datasets (`pipelineModel.transform()`).



---

## Component 4: Machine Learning Algorithms & Model Evaluation

### 4.1 Supervised Learning: Regression & Classification

* **Linear Regression**: Predicting continuous numeric target variables based on numeric feature columns.


* **Logistic Regression**: Classification tasks for categorical/binary target variables.


* Model structure: Requirement of 1 numeric label column and numeric feature vectors for regression problems.



### 4.2 Unsupervised Learning: Clustering

* Principles of unsupervised learning and cluster analysis.


* Partitioning unlabelled data points into clusters using K-Means.



### 4.3 Model Evaluation Metrics

* Evaluating regression models using `RegressionEvaluator`.


* Key performance metrics:
* Mean Squared Error (**MSE**)


* Mean Absolute Error (**MAE**)


* R-Squared (**$R^2$**)




* Extracting model coefficients and intercept values.



---

## Component 5: Advanced Spark ML Topics & Model Persistence

### 5.1 Graph Analytics with GraphFrames

* Graph processing capabilities in Spark using GraphFrames.


* Performing graph computations, motif finding, and structural graph analytics.



### 5.2 Model Persistence

* Saving trained ML pipeline models to disk (`pipelineModel.write().save()`) for production deployment.


* Loading persisted models (`PipelineModel.load()`) to generate predictions on unseen data.
