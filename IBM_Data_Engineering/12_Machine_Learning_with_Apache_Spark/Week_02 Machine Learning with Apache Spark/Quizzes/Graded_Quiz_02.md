Here is the complete **Graded Quiz 2: Machine Learning with Apache Spark** formatted in Markdown.

---

# Graded Quiz 2: Machine Learning with Apache Spark

This assessment covers key Apache Spark ML topics including data splitting, pipeline components (such as `VectorAssembler` and `StandardScaler`), regression algorithms, model metrics, Spark Session setup, and graph analytics with GraphFrames.

**Summary of Answers:**

* **Question 1:** B — `training_data, testing_data = data.randomSplit([0.6, 0.4])`
* **Question 2:** A — It combines a bunch of columns as a single vector column.
* **Question 3:** C — To reduce disk-based I/O costs
* **Question 4:** A — To ensure the efficient running and health of the Spark cluster
* **Question 5:** A — Linear regression
* **Question 6:** B — There will be 1 label column, which is numeric and multiple numeric feature columns.
* **Question 7:** A — `spark = SparkSession.builder.appName("Test App").getOrCreate()`
* **Question 8:** A — It is the process of grouping similar data points together into clusters.
* **Question 9:** D — `health.select(["height","weight"]).show()`
* **Question 10:** A — GraphFrames enables Spark to perform graph processing, run computations, and analyze standard graphs.

---

### Question 1

*In Spark PySpark, `randomSplit` takes a list of proportions summing to 1.0. To split into 60% training and 40% testing, supply `[0.6, 0.4]` assigned to `(training_data, testing_data)`.*

**Which is the syntax code to split the data into 60% training data and 40% testing data?**

* **A.** `testing_data, training_data = data.randomSplit([40, 60])`
* **B.** **`training_data, testing_data = data.randomSplit([0.6, 0.4])`** *(Correct)*
* **C.** `training_data, testing_data = data.randomSplit([0.4, 0.6])`
* **D.** `testing_data, training_data  = data.randomSplit([0.6, 0.4])`

---

### Question 2

*`VectorAssembler` is a feature transformer that concatenates multiple numerical or vector columns into a single vector column, which is required input for MLlib estimators.*

**What does a VectorAssembler do?**

* **A.** **It combines a bunch of columns as a single vector column.** *(Correct)*
* **B.** It combines two DataFrames into one.
* **C.** It combines the individual data elements into a column.
* **D.** It combines individual data elements into a row.

---

### Question 3

*By storing intermediate RDD and DataFrame partitions in RAM rather than reading/writing to disk at each stage, Spark significantly reduces disk I/O bottlenecks during repetitive and iterative computations.*

**What is the primary purpose of Spark's in-memory processing capability?**

* **A.** To enable real-time data stream processing
* **B.** To support complex data transformation tasks
* **C.** **To reduce disk-based I/O costs** *(Correct)*
* **D.** To improve data ingestion performance

---

### Question 4

*Data engineers and cluster administrators oversee Spark cluster health, resource utilization, and worker node stability to ensure pipeline reliability.*

**What is the role of data engineers in Spark cluster monitoring?**

* **A.** **To ensure the efficient running and health of the Spark cluster** *(Correct)*
* **B.** To troubleshoot issues related to data ingestion pipelines
* **C.** To optimize code and data structures for better performance
* **D.** To analyze and visualize data processed by Spark

---

### Question 5

*Predicting height (a continuous numerical target value) based on features like age and weight is a standard regression task, making Linear Regression the appropriate choice.*

**Your goal is to predict the height of a child, given the age and the weight. Which of the following algorithms will help you achieve that?**

* **A.** **Linear regression** *(Correct)*
* **B.** K-means
* **C.** Logistic regression
* **D.** RandomSplit

---

### Question 6

*Linear regression requires a continuous, numeric label column to predict, and numeric feature columns (or non-numeric features encoded into numerical vector representations).*

**Which is the correct statement for a linear regression problem?**

* **A.** There will be 1 label column, which is non-numeric and multiple non-numeric feature columns.
* **B.** **There will be 1 label column, which is numeric and multiple numeric feature columns.** *(Correct)*
* **C.** There will be 1 label column, which is non-numeric and multiple numeric feature columns.
* **D.** There will be 1 label column, which is text and multiple numeric feature columns.

---

### Question 7

*The standard PySpark entry point syntax uses `SparkSession.builder.appName("...").getOrCreate()` with camelCase method names.*

**Which is the correct syntax to create a Spark session with application name "Test App"?**

* **A.** **`spark = SparkSession.builder.appName("Test App").getOrCreate()`** *(Correct)*
* **B.** `spark = SparkSession.builder.appname("Test App").getOrCreate`
* **C.** `spark = SparkSession.builder.appname("Test App").createSession()`
* **D.** `spark = Sparksession.builder.appName("Test App").getOrCreateSession()`

---

### Question 8

*Clustering is an unsupervised learning technique used to partition unlabelled data points into distinct subsets or groups based on feature similarity.*

**Which statement best defines Clustering using Spark ML?**

* **A.** **It is the process of grouping similar data points together into clusters.** *(Correct)*
* **B.** It discovers patterns and structures based on their randomness.
* **C.** It relies on predefined labels or target variables.
* **D.** It is a supervised learning technique.

---

### Question 9

*In PySpark DataFrames, columns are selected using `.select(["col1", "col2"])` or `.select("col1", "col2")`, followed by `.show()` to display the result.*

**Which is the correct syntax to display the columns "height" and "weight" from the dataframe named "health"?**

* **A.** `health.show(["height","weight"])`
* **B.** `health.show("height","weight")`
* **C.** `health.selectcolumns("height","weight").show()`
* **D.** **`health.select(["height","weight"]).show()`** *(Correct)*

---

### Question 10

*GraphFrames is a PySpark package that integrates graph processing with Spark DataFrames, offering motif finding, graph queries, and built-in algorithms like PageRank and Shortest Paths.*

**Which statement best defines GraphFrames?**

* **A.** **GraphFrames enables Spark to perform graph processing, run computations, and analyze standard graphs.** *(Correct)*
* **B.** GraphFrames does not require setting a directory for checkpoints.
* **C.** GraphFrames does not contain any built-in algorithms; you can download them as a separate package as per your requirements.
* **D.** GraphFrames is an integral part of the Spark installation and need not be downloaded as a separate package.
