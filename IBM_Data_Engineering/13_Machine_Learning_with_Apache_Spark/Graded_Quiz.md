Here is the **Graded Quiz: Data Engineering for Machine Learning using Apache Spark** formatted in Markdown, complete with labeled options (A, B, C, D), explanations for each correct answer, and clear answer indications.

---

### Graded Quiz: Data Engineering for Machine Learning using Apache Spark

**Summary of Correct Answers:**

* **Question 1:** **A** — DataFrame and Dataset APIs
* **Question 2:** **A** — Update mode
* **Question 3:** **A** — SparkSQL
* **Question 4:** **A** — CountVectorizer
* **Question 5:** **D** — `VectorAssembler`, `StandardScaler`, `Linear Regression`
* **Question 6:** **D** — Load
* **Question 7:** **A** — Converts categorical string columns into numerical indices.
* **Question 8:** **A** — Converts text into words.
* **Question 9:** **A** — `PipelineModel`
* **Question 10:** **A** — Transform



---

### Question 1

Spark Structured Streaming is built directly on the Spark SQL engine and uses the DataFrame and Dataset APIs to process continuous data streams in the same way you process static batch data.

**Which API does Apache Spark Structured Streaming use for processing streaming data?**

* **A.** **DataFrame and Dataset APIs** *(Correct)*
* **B.** Spark Streaming API
* **C.** Spark SQL API
* **D.** Kafka Streaming API



---

### Question 2

In Spark Structured Streaming, Update mode writes only the rows in the result table that were updated since the last trigger, making it well-suited for stateful aggregations and managing late-arriving data points without rewriting the entire table.

**Which output mode in Spark Structured Streaming is particularly useful for managing late-arriving data points?**

* **A.** **Update mode** *(Correct)*
* **B.** Complete mode
* **C.** Overwrite mode
* **D.** Append mode



---

### Question 3

SparkSQL allows you to run SQL queries directly against DataFrames (for example, after registering them as temporary views) alongside programmatic DataFrame operations.

**Which Spark feature allows you to query a dataframe?**

* **A.** **SparkSQL** *(Correct)*
* **B.** RDD
* **C.** DataFrame
* **D.** Pipeline



---

### Question 4

`CountVectorizer` is a feature extractor that converts a collection of text documents (arrays of tokens) into vectors of token counts based on a vocabulary.

**Which transformer/extractor counts the occurrences of each term in the text and constructs a vector representation?**

* **A.** **CountVectorizer** *(Correct)*
* **B.** `StringIndexer`
* **C.** `StopWordsRemover`
* **D.** `StandardScaler`



---

### Question 5

In a Spark ML pipeline, `VectorAssembler` must run first to combine raw numeric columns into a single feature vector column, `StandardScaler` runs next to normalize that vector, and `Linear Regression` runs last to train the model on the scaled features.

**In a certain SparkML pipeline, there are these 3 stages `StandardScaler`, `VectorAssembler`, and `Linear Regression`. Which of the following is the correct order?**

* **A.** `Linear Regression`, `StandardScaler`, `VectorAssembler`
* **B.** `StandardScaler`, `VectorAssembler`, `Linear Regression`
* **C.** `StandardScaler`, `Linear Regression`, `VectorAssembler`
* **D.** **`VectorAssembler`, `StandardScaler`, `Linear Regression`** *(Correct)*



---

### Question 6

Saving cleaned or processed data to a destination storage format (such as Parquet) occurs in the **Load** phase—the final stage of the Extract, Transform, Load (ETL) process.

**In which phase of the ETL are you likely to encounter "save data to parquet file"?**

* **A.** Transform
* **B.** Model Building
* **C.** Extract
* **D.** **Load** *(Correct)*



---

### Question 7

`StringIndexer` encodes a string column of categorical labels into a column of numeric label indices, ordered by label frequency (with index 0 assigned to the most frequent value).

**What does a StringIndexer do?**

* **A.** **Converts categorical string columns into numerical indices.** *(Correct)*
* **B.** Converts numerical columns into strings.
* **C.** Indexes strings so that they can be accessed quicker.
* **D.** Converts floating point columns into string indices.



---

### Question 8

`Tokenizer` splits a raw text string (typically converting it to lowercase first) by whitespace into a list of individual words (tokens).

**What does a Tokenizer do?**

* **A.** **Converts text into words.** *(Correct)*
* **B.** Converts text into symbols called tokens.
* **C.** Assigns a token to each row of the dataset.
* **D.** Is used to compress text.



---

### Question 9

After fitting and saving a Spark ML `Pipeline`, you use `PipelineModel.load("path")` to reload the persisted model for making predictions on new data.

**Which PySpark component is used to load a stored model?**

* **A.** **`PipelineModel`** *(Correct)*
* **B.** `Pipeline`
* **C.** `Model`
* **D.** `ModelLoader`



---

### Question 10

Data validation—along with cleaning, deduplicating, handling nulls, and type checking—takes place during the **Transform** phase of the ETL pipeline, after data is extracted and before it is loaded into storage.

**In which phase of the ETL process would you typically perform "data validation"?**

* **A.** **Transform** *(Correct)*
* **B.** Load
* **C.** Extract
* **D.** Model Building
