## **Module 3: Data Engineering for Machine Learning using Apache Spark**

### Module 3 Overview

Module 3 bridges the gap between raw data engineering and production machine learning in Apache Spark. While Module 2 focused on building individual models with SparkML, this module covers the surrounding data infrastructure: querying structured datasets with **Spark SQL**, running **Extract-Transform-Load (ETL)** workloads, processing real-time data with **Spark Structured Streaming**, preparing inputs through **feature extraction and transformation**, chaining steps together using **machine learning pipelines**, and saving trained models for reuse via **model persistence**.

---

### 1. Spark SQL & Data Analysis

Before transforming or modeling data, data engineers need a reliable way to query and explore large datasets:

* **Spark SQL:** Introduces how Spark SQL enables structured data querying and analysis within the Spark ecosystem (4 min video).
* **Hands-on Lab:** **Analyze a dataset using SparkSQL** (30 min), providing practical experience writing queries and inspecting datasets directly in Spark.

### 2. ETL Workloads in Spark

Moving and reshaping data across systems is a core responsibility of data engineering for ML:

* **ETL Workloads:** Covers the Extract-Transform-Load process and how Spark transfers data from one source to another destination across varying data formats and structures (4 min video).
* **Hands-on Lab:** **ETL using Spark** (30 min), where you build and execute an ETL workflow to ingest, transform, and output data.

### 3. Spark Structured Streaming

Modern ML and data systems often rely on continuous, real-time data rather than static batches:

* **Spark Structured Streaming:** Explains Structured Streaming's role in processing streaming data using Spark SQL and introduces the key terms associated with streaming workloads (4 min video).
* **Hands-on Lab:** **Leveraging Apache Spark for Smart Building HVAC Monitoring** (10 min), applying streaming concepts to a real-time monitoring scenario.

### 4. Feature Extraction and Transformation

Raw data rarely enters a machine learning algorithm directly; it must be cleaned, encoded, and shaped into numeric features:

* **Feature Extraction and Transformation:** Covers how Spark extracts and transforms features to prepare datasets for ML models (7 min video).
* **Hands-on Lab:** **Feature Extraction and Transformation Lab** (30 min), practicing feature engineering operations inside Spark.

### 5. Machine Learning Pipelines using Spark

To make workflows repeatable, maintainable, and scalable, individual steps are organized into pipelines:

* **Data Engineering vs. Machine Learning Pipelines:** A comparative reading highlighting how traditional data pipelines differ from ML pipelines (8 min).
* **Machine Learning Pipelines using Spark:** Demonstrates the process and benefits of combining data preprocessing, feature transformation, and model training into a unified SparkML pipeline (7 min video).
* **Hands-on Lab:** **PipeLine creation using SparkML** (30 min), giving hands-on experience assembling an end-to-end SparkML pipeline.

### 6. Model Persistence

Once a model or pipeline is trained, it needs to be saved and reloaded for future inference without retraining from scratch:

* **Model Persistence:** Explains the concept of saving and loading trained ML models and why it plays a critical role in operational ML workflows (5 min video).
* **Real-Time Use Case of Model Persistence:** A reading illustrating practical, real-world scenarios where persisted models are deployed and reused (15 min).
* **Hands-on Lab:** **Model Persistence** (30 min), practicing saving and reloading models in Spark.

### 7. Review & Assessment

* **Practice Quiz:** *Data Engineering for Machine Learning using Apache Spark* *(started, grade pending)*.
* **Module 3 Glossary:** A 4-minute reference reading consolidating key terminology *(completed)*.

Would you like a similar long-form summary of **Module 4: Final Project** to wrap up the course?
