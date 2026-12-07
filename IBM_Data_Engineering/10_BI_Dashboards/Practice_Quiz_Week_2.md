## Practice Quiz: Designing, Modeling and Implementing Data Warehouses

---

### Question 1

Choose the statement that best describes what pivoting data cube entails.

* **A)** Changing the point of view you may choose to analyze something from **(Correct Answer)**
* **B)** Not changing the point of view
* **C)** Changing information content
* **D)** None of these statements are correct

> **Explainer:** Pivoting (or rotating) a data cube allows an analyst to change the dimensional perspective or point of view, enabling data to be examined and sliced along different axes.

---

### Question 2

A dimension is variable that categorizes facts. What are dimensions called by statisticians and machine learning engineers?

* **A)** Numerical measures
* **B)** Foreign keys
* **C)** Categorical variables **(Correct Answer)**
* **D)** Accumulating snapshot

> **Explainer:** In statistics and machine learning, variables that categorize, group, or qualitative describe data points are referred to as categorical variables (or features).

---

### Question 3

The general architectural model for an Enterprise Data Warehouse consists of several components. Which of these components is also known as “hub and spoke” architecture?

* **A)** Staging and sandbox areas
* **B)** Data sources
* **C)** Data Marts **(Correct Answer)**
* **D)** ETL layer

> **Explainer:** In enterprise data warehousing (such as Bill Inmon's Corporate Information Factory architecture), the centralized data warehouse acts as the hub while dependent data marts branch out like spokes.

---

### Question 4

Which of the following general principles do you need to consider when designing a data model for a star schema?

* **A)** Selecting a business process
* **B)** All of these are design considerations when designing a data model for a star schema **(Correct Answer)**
* **C)** Identifying the facts
* **D)** Identifying the dimensions

> **Explainer:** Dimensional modeling for a star schema requires a comprehensive approach that includes selecting the business process, defining the grain, and identifying both the descriptive dimensions and numerical facts.

---

### Question 5

A staging area can have many functions. Some typical ones include integration, change detection, scheduling, data cleansing and validation, aggregating data, and normalizing data. What does aggregating data mean?

* **A)** You can handle missing values and duplicated records
* **B)** You can use the staging area to summarize data **(Correct Answer)**
* **C)** To manage extraction of new and modified data as needed
* **D)** To enforce consistency of data types, or names of categories

> **Explainer:** Data aggregation involves combining, rolling up, or summarizing detailed transactional records into higher-level aggregates for efficient reporting and analysis.
