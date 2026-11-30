Here is the complete **Graded Quiz: Data Engineering for Machine Learning using Apache Spark** formatted in Markdown, complete with labeled options (A, B, C, D), explanatory notes for each question, and explicit indications of the correct answers.

---

# Graded Quiz: Data Engineering for Machine Learning using Apache Spark

**Summary of Correct Answers:**

* **Question 1:** **A** — DataFrame and Dataset APIs
* **Question 2:** **A** — Update mode
* **Question 3:** **A** — SparkSQL
* **Question 4:** **A** — CountVectorizer
* **Question 5:** **D** — VectorAssembler, StandardScaler, Linear Regression
* **Question 6:** **D** — Load
* **Question 7:** **A** — Converts categorical string columns into numerical indices.
* **Question 8:** **A** — Converts text into words.
* **Question 9:** **A** — PipelineModel
* **Question 10:** **A** — Transform

---

### Question 1

*Spark Structured Streaming is built on top of the Spark SQL engine, utilizing high-level DataFrame and Dataset APIs to process real-time streaming data as unbounded tables.*

**Which API does Apache Spark Structured Streaming use for processing streaming data?**

* **A.** **DataFrame and Dataset APIs** *(Correct)*
* **B.** Spark Streaming API
* **C.** Spark SQL API
* **D.** Kafka Streaming API

---

### Question 2

*In Structured Streaming, Update mode only outputs rows that were updated since the last trigger. This makes it ideal for handling late-arriving data and updating stateful aggregations efficiently.*

**Which output mode in Spark Structured Streaming is particularly useful for managing late-arriving data points?**

* **A.** **Update mode** *(Correct)*
* **B.** Complete mode
* **C.** Overwrite mode
* **D.** Append mode

---

### Question 3

*SparkSQL allows users to query structured DataFrame data using standard SQL queries and relational operations.*

**Which Spark feature allows you to query a dataframe?**

* **A.** **SparkSQL** *(Correct)*
* **B.** RDD
* **C.** DataFrame
* **D.** Pipeline

---

### Question 4

*`CountVectorizer` converts a collection of text documents to vectors of token counts, capturing frequency representations for ML algorithms.*

**Which transformer/extractor counts the occurrences of each term in the text and constructs a vector representation?**

* **A.** **CountVectorizer** *(Correct)*
* **B.** StringIndexer
* **C.** StopWordsRemover
* **D.** StandardScaler

---

### Question 5

In a PySpark ML pipeline, individual raw features must first be concatenated into a single vector column (`VectorAssembler`), then feature scaling is applied (`StandardScaler`), and finally the model estimator (`LinearRegression`) processes the scaled features.

**In a certain SparkML pipeline, there are these 3 stages StandardScaler, VectorAssembler, and Linear Regression. Which of the following is the correct order?**

* **A.** Linear Regression, StandardScaler, VectorAssembler
* **B.** StandardScaler, VectorAssembler, Linear Regression
* **C.** StandardScaler, Linear Regression, VectorAssembler
* **D.** **VectorAssembler, StandardScaler, Linear Regression** *(Correct)*

---

### Question 6

In the ETL (Extract, Transform, Load) pipeline, saving or persisting cleaned datasets (e.g., to Parquet format) represents the final **Load** phase.

**In which phase of the ETL are you likely to encounter "save data to parquet file"?**

* **A.** Transform
* **B.** Model Building
* **C.** Extract
* **D.** **Load** *(Correct)*

---

### Question 7

`StringIndexer` encodes categorical string columns into columns of category indices, which are required numerical inputs for estimators in PySpark.

**What does a StringIndexer do?**

* **A.** **Converts categorical string columns into numerical indices.** *(Correct)*
* **B.** Converts numerical columns into strings.
* **C.** Indexes strings so that they can be accessed quicker.
* **D.** Converts floating point columns into string indices.

---

### Question 8

*A `Tokenizer` splits a stream of text (like a sentence) into discrete individual words or tokens based on whitespace boundaries.*

**What does a Tokenizer do?**

* **A.** **Converts text into words.** *(Correct)*
* **B.** Converts text into symbols called tokens.
* **C.** Assigns a token to each row of the dataset.
* **D.** Is used to compress text.

---

### Question 9

In PySpark MLlib, saved pipeline models are persisted via `pipelineModel.write().save()` and loaded back into memory using `PipelineModel.load()`.

**Which Pyspark component is used to load a stored model?**

* **A.** **PipelineModel** *(Correct)*
* **B.** Pipeline
* **C.** Model
* **D.** ModelLoader

---

### Question 10

Data validation—such as checking for nulls, dropping duplicates, casting data types, and verifying schema consistency—is performed during the **Transform** phase of ETL.

**In which phase of the ETL process would you typically perform "data validation"?**

* **A.** **Transform** *(Correct)*
* **B.** Load
* **C.** Extract
* **D.** Model Building
