# Databases and SQL for Data Science with Python

**Provider:** IBM (Coursera — Course 6 of 11 in the IBM Data Analyst Professional Certificate)  
**Instructors:** Hima Vasudevan, Rav Ahuja  
**Status:** All Required Graded Assessments Completed (100% across Modules 1–4 and Final Exam)

## Course Overview

This course builds core relational database and SQL querying skills for data analysis and data science workflows. Learners progress from basic CRUD operations (`SELECT`, `INSERT`, `UPDATE`, `DELETE`) and schema management (`CREATE`, `ALTER`, `TRUNCATE`, `DROP`) to intermediate filtering, grouping, built-in functions, subqueries, and Python database integration in Jupyter Notebooks (using SQLite, DB-API, and SQL Magic), culminating in a real-world multi-dataset analysis of the City of Chicago and an optional Data Engineering module covering views, stored procedures, ACID transactions, and explicit joins.

---

## Syllabus & Module Breakdown

### Module 1: Getting Started with SQL
* **Focus:** Relational database fundamentals and core SQL data manipulation statements.
* **Key Lessons & Labs:**
  * Introduction to Databases & Basic `SELECT` Statements
  * Refining Query Results with `WHERE`, `COUNT`, `DISTINCT`, and `LIMIT`
  * Adding and Modifying Records with `INSERT`, `UPDATE`, and `DELETE`
  * **Hands-on Labs:** Simple `SELECT` Statements; `COUNT`, `DISTINCT`, `LIMIT`; `INSERT`, `UPDATE`, and `DELETE`
* **Assessment:** Graded Quiz: Basic SQL (**100%**)

---

### Module 2: Introduction to Relational Databases and Tables
* **Focus:** Relational data modeling, DDL vs. DML statements, and table lifecycle management.
* **Key Lessons & Labs:**
  * Relational Database Concepts & Relational Model Constraints
  * Types of SQL Statements (DDL vs. DML)
  * Creating, Modifying, Clearing, and Deleting Tables (`CREATE TABLE`, `ALTER`, `TRUNCATE`, `DROP`)
  * Working with SQL Scripts and Cloud Database Instances (MySQL / optional IBM Db2)
  * **Hands-on Labs:** `CREATE`, `ALTER`, `TRUNCATE`, `DROP`; Create and Load Tables using SQL Scripts
* **Assessment:** Graded Quiz: Relational DB Concepts and Tables (**100%**)

---

### Module 3: Intermediate SQL
* **Focus:** Pattern matching, result sorting/grouping, built-in scalar and aggregate functions, subqueries, and multi-table querying.
* **Key Lessons & Labs:**
  * Searching with String Patterns (`LIKE`) and Ranges (`BETWEEN`)
  * Sorting (`ORDER BY`) and Grouping (`GROUP BY`, `HAVING`) Result Sets
  * Built-in Database Functions (Aggregate, Scalar, String, Date, and Time functions)
  * Sub-Queries, Nested Selects, and Querying Multiple Tables (Implicit Joins)
  * **Hands-on Labs:** String Patterns, Sorting and Grouping; Built-in Functions; Sub-queries and Nested Selects; Working with Multiple Tables
* **Assessments:**
  * Graded Quiz: Refining Your Results (**100%**)
  * Graded Quiz: Functions, Multiple Tables, and Sub-queries (**100%**)

---

### Module 4: Accessing Databases using Python
* **Focus:** Integrating SQL databases into Python and Jupyter Notebook data analysis workflows.
* **Key Lessons & Labs:**
  * Connecting to Databases with Python DB-API (`sqlite3` / optional `ibm_db`)
  * Creating Tables, Loading Data, and Executing Queries from Python
  * Using Jupyter SQL Magic (`%sql` and `%%sql`) and Analyzing Query Results with Pandas
  * **Hands-on Labs:** Creating Tables, Inserting and Querying Data; Accessing Databases with SQL Magic; Analyzing a Real-World Data Set
* **Assessment:** Graded Quiz: Accessing Databases using Python (**100%**)

---

### Module 5: Course Assignment
* **Focus:** Applying SQL and Python querying skills to analyze multiple real-world City of Chicago datasets.
* **Key Deliverables:**
  * Inspecting database metadata, table schemas, and column details
  * Writing analytical SQL queries across Chicago census, crime, and public school datasets
  * **Hands-on Lab:** Working with a Real-World Dataset
* **Assessment:** Final Exam (**100%**)

---

### Module 6: Bonus Module — Advanced SQL for Data Engineers
* **Focus:** Advanced database programmability, transaction control, and explicit multi-table joins (optional for the Data Analyst/Data Science tracks; required for Data Engineering).
* **Key Lessons & Labs:**
  * Creating and Querying Database **Views**
  * Writing and Calling **Stored Procedures**
  * **ACID Transactions** (`BEGIN`, `COMMIT`, `ROLLBACK`)
  * Explicit **JOIN Statements** (`INNER JOIN`, `LEFT OUTER JOIN`, `RIGHT OUTER JOIN`, `FULL OUTER JOIN`)
  * **Hands-on Labs:** Using Views; Stored Procedures; Committing and Rolling Back a Transaction; Joins
