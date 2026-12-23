Here is **Graded Quiz 2: Machine Learning with Apache Spark** formatted in Markdown, with labeled options (A, B, C, D), explanations for each correct answer, and clear answer indications.

---

### Graded Quiz 2: Machine Learning with Apache Spark

This assessment evaluates foundational PySpark and Apache Spark MLlib concepts, including data splitting, feature transformation with `VectorAssembler`, in-memory processing benefits, cluster monitoring, supervised vs. unsupervised learning algorithms, `SparkSession` initialization, DataFrame column selection, and graph analytics with GraphFrames.

**Summary of Correct Answers:**

* **Question 1:** **B** — `training_data, testing_data = data.randomSplit([0.6, 0.4])`
* **Question 2:** **A** — It combines a bunch of columns as a single vector column.
* **Question 3:** **C** — To reduce disk-based I/O costs
* **Question 4:** **A** — To ensure the efficient running and health of the Spark cluster
* **Question 5:** **A** — Linear regression
* **Question 6:** **B** — There will be 1 label column, which is numeric and multiple numeric feature columns.
* **Question 7:** **A** — `spark = SparkSession.builder.appName("Test App").getOrCreate()`
* **Question 8:** **A** — It is the process of grouping similar data points together into clusters.
* **Question 9:** **D** — `health.select(["height","weight"]).show()`
* **Question 10:** **D** — GraphFrames enables Spark to perform graph processing, run computations, and analyze standard graphs.



---

### Question 1

*In PySpark, `randomSplit()` takes a list of decimal weights that sum to 1.0 and returns the resulting DataFrames in the exact same order. To allocate 60% to training and 40% to testing, pass `[0.6, 0.4]` and assign it to `training_data, testing_data`.*

**Which is the syntax code to split the data into 60% training data and 40% testing data?**

* **A.** `testing_data, training_data = data.randomSplit([40, 60])`
* **B.** **`training_data, testing_data = data.randomSplit([0.6, 0.4])`** *(Correct)*
* **C.** `training_data, testing_data = data.randomSplit([0.4, 0.6])`
* **D.** `testing_data, training_data  = data.randomSplit([0.6, 0.4])`



---

### Question 2

*`VectorAssembler` is a feature transformer in Spark MLlib that merges multiple feature columns into a single vector column, which is the input format required by Spark ML algorithms.*

**What does a VectorAssembler do?**

* **A.** **It combines a bunch of columns as a single vector column.** *(Correct)*
* **B.** It combines two DataFrames into one.
* **C.** It combines the individual data elements into a column.
* **D.** It combines individual data elements into a row.



---

### Question 3

*By keeping intermediate data partitions in RAM rather than repeatedly reading from and writing to disk between operations, Spark dramatically reduces disk I/O overhead and speeds up iterative workloads.*

**What is the primary purpose of Spark's in-memory processing capability?**

* **A.** To enable real-time data stream processing
* **B.** To support complex data transformation tasks
* **C.** **To reduce disk-based I/O costs** *(Correct)*
* **D.** To improve data ingestion performance



---

### Question 4

*In Spark cluster monitoring, data engineers focus on tracking cluster health, resource utilization, and operational stability to keep distributed workloads running smoothly.*

**What is the role of data engineers in Spark cluster monitoring?**

* **A.** **To ensure the efficient running and health of the Spark cluster** *(Correct)*
* **B.** To troubleshoot issues related to data ingestion pipelines
* **C.** To optimize code and data structures for better performance
* **D.** To analyze and visualize data processed by Spark



---

### Question 5

*Because the target variable (height) is a continuous numerical value predicted from continuous input features (age and weight), this is a regression problem—making Linear Regression the appropriate algorithm.*

**Your goal is to predict the height of a child, given the age and the weight. Which of the following algorithms will help you achieve that?**

* **A.** **Linear regression** *(Correct)*
* **B.** K-means
* **C.** Logistic regression
* **D.** RandomSplit



---

### Question 6

*Linear regression models a continuous numeric outcome (1 numeric label column) as a function of numeric input variables (multiple numeric feature columns).*

**Which is the correct statement for a linear regression problem?**

* **A.** There will be 1 label column, which is non-numeric and multiple non-numeric feature columns.
* **B.** **There will be 1 label column, which is numeric and multiple numeric feature columns.** *(Correct)*
* **C.** There will be 1 label column, which is non-numeric and multiple numeric feature columns.
* **D.** There will be 1 label column, which is text and multiple numeric feature columns.



---

### Question 7

*PySpark initializes a session using camelCase method names on `SparkSession.builder`: `.appName("...")` followed by `.getOrCreate()` with parentheses.*

**Which is the correct syntax to create a Spark session with application name "Test App"?**

* **A.** **`spark = SparkSession.builder.appName("Test App").getOrCreate()`** *(Correct)*
* **B.** `spark = SparkSession.builder.appname("Test App").getOrCreate`
* **C.** `spark = SparkSession.builder.appname("Test App").createSession()`
* **D.** `spark = Sparksession.builder.appName("Test App").getOrCreateSession()`



---

### Question 8

*Clustering is an unsupervised machine learning technique that organizes unlabeled data points into distinct groups (clusters) based on shared similarity or patterns.*

**Which statement best defines Clustering using Spark ML?**

* **A.** **It is the process of grouping similar data points together into clusters.** *(Correct)*
* **B.** It discovers patterns and structures based on their randomness.
* **C.** It relies on predefined labels or target variables.
* **D.** It is a supervised learning technique.



---

### Question 9

*In PySpark DataFrames, you first select the desired columns using `.select(["col1", "col2"])` and then display the resulting rows with `.show()`.*

**Which is the correct syntax to display the columns "height" and "weight" from the dataframe named "health"?**

* **A.** `health.show(["height","weight"])`
* **B.** `health.show("height","weight")`
* **C.** `health.selectcolumns("height","weight").show()`
* **D.** **`health.select(["height","weight"]).show()`** *(Correct)*



---

### Question 10

*GraphFrames is an external Apache Spark package built on DataFrames that provides graph processing, computations, queries, and built-in graph algorithms (such as PageRank and Shortest Paths).*

**Which statement best defines GraphFrames?**

* **A.** GraphFrames does not contain any built-in algorithms; you can download them as a separate package as per your requirements.
* **B.** GraphFrames is an integral part of the Spark installation and need not be downloaded as a separate package.
* **C.** GraphFrames does not require setting a directory for checkpoints.
* **D.** **GraphFrames enables Spark to perform graph processing, run computations, and analyze standard graphs.** *(Correct)*
