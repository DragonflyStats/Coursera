# Module 02 Practice Quiz Review: Data Engineering for Machine Learning using Apache Spark

**Answer Key Overview:**

* **Question 1:** **A** — The time taken for the data to process from source to sink.
* **Question 2:** **D** — Pipeline
* **Question 3:** **D** — StandardScaler
* **Question 4:** **A** — NLP (Natural Language Processing)
* **Question 5:** **A** — Transform

---

### Question 1

*End-to-end latency measures the total time required for a data record to travel from its initial entry point (the source) through all intermediate processing transformations to its final destination (the sink).*

**What does end-to-end latency measure in streaming data processing?**

* **A.** **The time taken for the data to process from source to sink.** *(Correct)*
* **B.** The time at which the data arrives for processing.
* **C.** The time at which a data point is created.
* **D.** The time needed for the data to update after initial processing.

---

### Question 2

In Spark MLlib, complete workflow `Pipeline` objects (and `PipelineModel` instances) can be persisted to disk using `.write().save()` and subsequently reloaded using `PipelineModel.load()`.

**Which Spark feature allows you to persist a trained model?**

* **A.** Spark SQL
* **B.** RDD
* **C.** DataFrame
* **D.** **Pipeline** *(Correct)*

---

### Question 3

`StandardScaler` rescales vector features by standardizing each feature to have unit standard deviation and/or zero mean, preventing features with large scales from dominating machine learning algorithms.

**Which transformer/extractor helps rescale features with different scales or units?**

* **A.** Tokenizer
* **B.** StringIndexer
* **C.** StopWordsRemover
* **D.** **StandardScaler** *(Correct)*

---

### Question 4

*`StopWordsRemover` filters out common, non-informative words (such as "the", "is", "at") from text token sequences, making it a standard preprocessing step in Natural Language Processing (NLP).*

**In what kind of application are you most likely to use `StopWordsRemover`?**

* **A.** **NLP (Natural Language Processing)** *(Correct)*
* **B.** Share price prediction
* **C.** Customer clustering
* **D.** Credit card fraud detection

---

### Question 5

In the ETL (Extract, Transform, Load) pipeline, cleaning operations—such as handling null values, casting data types, and dropping duplicate rows—take place during the **Transform** phase before the data is saved or loaded to disk.

**In which phase of the ETL are you likely to encounter "duplicate data removal"?**

* **A.** **Transform** *(Correct)*
* **B.** Model Building
* **C.** Extract
* **D.** Load
