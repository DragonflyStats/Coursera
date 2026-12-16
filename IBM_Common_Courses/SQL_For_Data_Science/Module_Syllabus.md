## Databases and SQL for Data Science with Python — Comprehensive Syllabus

**Provider:** IBM (Coursera — Course 6 of 11 in the IBM Data Analyst Professional Certificate)

**Instructors:** Hima Vasudevan (Data Scientist, IBM), Rav Ahuja (CCO & Global Program Director, IBM Skills Network)

**Level:** Beginner | **Estimated Commitment:** 6 weeks (2–4 hours/week)

---

### Course Overview

This course provides a comprehensive, hands-on foundation in relational databases and Structured Query Language (SQL) tailored for data analysis, data science, and data engineering workflows. Learners start with fundamental CRUD operations (`SELECT`, `INSERT`, `UPDATE`, `DELETE`) and relational schema design (`CREATE`, `ALTER`, `TRUNCATE`, `DROP`), advance through pattern matching, grouping, built-in scalar/aggregate functions, subqueries, and multi-table joins, and integrate SQL directly into Python and Jupyter Notebook environments using DB-API and SQL Magic. The curriculum culminates in an applied capstone analysis of real-world City of Chicago datasets and an optional bonus module covering advanced Data Engineering features (Views, Stored Procedures, ACID Transactions, and explicit `JOIN` operations).

---

### Module 1: Getting Started with SQL

**Focus:** Introducing relational database fundamentals, core data retrieval statements, result-set filtering, and basic record manipulation.

* **Key Learning Objectives:**
* Understand the purpose and structure of relational databases in modern data ecosystems (including cloud platforms such as IBM watsonx.data).
* Retrieve records from database tables using `SELECT` statements.
* Filter query outputs conditionally using the `WHERE` clause and comparison/logical operators.
* Summarize and restrict query results using `COUNT`, `DISTINCT`, and `LIMIT`.
* Insert, modify, and remove table rows using `INSERT`, `UPDATE`, and `DELETE`.


* **Core Lessons & Labs:**
* Introduction to Databases & `SELECT` Statement Fundamentals
* Using `COUNT`, `DISTINCT`, and `LIMIT`
* `INSERT`, `UPDATE`, and `DELETE` Statements
* **Hands-on Labs:** Simple `SELECT` Statements; `COUNT`, `DISTINCT`, `LIMIT`; `INSERT`, `UPDATE`, and `DELETE`
* Reference Materials: SQL Basics Cheat Sheet (`SELECT`, `INSERT`, `UPDATE`, `DELETE`, `COUNT`, `DISTINCT`, `LIMIT`)


* **Graded Assessment:**
* Graded Quiz: Basic SQL



---

### Module 2: Introduction to Relational Databases and Tables

**Focus:** Mastering relational database architecture, constraints, Data Definition Language (DDL) vs. Data Manipulation Language (DML), and table lifecycle management.

* **Key Learning Objectives:**
* Explain relational model concepts, primary/foreign keys, and entity-relationship constraints.
* Differentiate between DDL (schema-defining) and DML (data-modifying) SQL statements.
* Create, alter, empty, and drop database tables using `CREATE TABLE`, `ALTER TABLE`, `TRUNCATE TABLE`, and `DROP TABLE`.
* Execute multi-statement `.sql` scripts to create and populate database schemas in MySQL and cloud database instances (IBM Db2).


* **Core Lessons & Labs:**
* Relational Database Concepts & Understanding Relational Model Constraints
* Types of SQL Statements (DDL vs. DML)
* `CREATE TABLE`, `ALTER`, `DROP`, and `TRUNCATE` Statements
* SQL Scripts — Uses and Applications & Cloud Database Instance Setup
* **Hands-on Labs:** `CREATE`, `ALTER`, `TRUNCATE`, `DROP`; Create and Load Tables using SQL Scripts; [Optional] Hands-on Lab Using IBM Db2
* Reference Materials: SQL Cheat Sheet (`CREATE TABLE`, `ALTER`, `DROP`, `TRUNCATE`)


* **Graded Assessment:**
* Graded Quiz: Relational DB Concepts and Tables



---

### Module 3: Intermediate SQL

**Focus:** Refining complex query outputs through pattern matching, sorting, grouping, built-in functions, nested subqueries, and multi-table retrieval.

* **Key Learning Objectives:**
* Filter text and numeric ranges using string patterns (`LIKE` with `%` and `_` wildcards) and `BETWEEN`.
* Sort query output ascending or descending with `ORDER BY` and aggregate rows into summary buckets with `GROUP BY` and `HAVING`.
* Apply built-in aggregate (`SUM`, `AVG`, `MIN`, `MAX`), scalar, string, and date/time functions directly within SQL queries.
* Construct nested subqueries inside `SELECT`, `FROM`, and `WHERE` clauses (including column expressions and derived tables).
* Query and combine data across multiple related tables using subqueries and implicit joins.


* **Core Lessons & Labs:**
* **Part 1 (Refining Results):** Using String Patterns and Ranges; Sorting Result Sets (`ORDER BY`); Grouping Result Sets (`GROUP BY`)
* **Part 2 (Functions, Subqueries & Multiple Tables):** Built-in Database Functions; Date and Time Built-in Functions; Sub-Queries and Nested Selects; Working with Multiple Tables
* **Hands-on Labs:** String Patterns, Sorting and Grouping; Built-in Functions; Sub-queries and Nested Selects; Working with Multiple Tables
* Reference Materials: SQL Cheat Sheets (`LIKE`, `ORDER BY`, `GROUP BY`; `FUNCTIONS` and Implicit `JOIN`)


* **Graded Assessments:**
* Graded Quiz: Refining Your Results
* Graded Quiz: Functions, Multiple Tables, and Sub-queries



---

### Module 4: Accessing Databases using Python

**Focus:** Connecting Python applications and Jupyter Notebooks to relational databases to execute queries, manage tables, and analyze data with Pandas.

* **Key Learning Objectives:**
* Understand Python DB-API architecture (`connection` and `cursor` objects) for programmatic database access.
* Connect to SQLite (and optionally IBM Db2 via `ibm_db`), create tables, load CSV datasets, and run parameterized queries from Python.
* Use Jupyter Notebook SQL Magic (`%sql` and `%%sql`) to write clean inline SQL queries and capture results directly into Pandas DataFrames for exploratory analysis and visualization.


* **Core Lessons & Labs:**
* How to Access Databases Using Python & Writing Code using DB-API
* Accessing Databases with SQL Magic (`%sql` / `%%sql`)
* Analyzing Data with Python & Pandas
* **Hands-on Labs:** Creating Tables, Inserting and Querying Data; Accessing Databases with SQL Magic; Analyzing a Real-World Data Set; [Optional] IBM Db2 Python Labs
* Reference Materials: SQL Cheat Sheet: Accessing Databases using Python


* **Graded Assessment:**
* Graded Quiz: Accessing Databases using Python



---

### Module 5: Course Assignment

**Focus:** Applying end-to-end SQL and Python analytical skills to solve real-world investigative questions across multiple municipal datasets.

* **Key Learning Objectives:**
* Inspect database system catalogs and metadata to discover table names, column data types, and row counts.
* Write complex, multi-condition SQL queries in Jupyter Notebooks across real-world **City of Chicago** datasets (socioeconomic/census indicators, Chicago public schools, and Chicago crime records).
* Translate business and civic questions into accurate SQL aggregations, subqueries, and cross-table analyses.


* **Core Lessons & Labs:**
* Working with Real-World Datasets & Getting Table and Column Details
* **Hands-on Labs:** Working with a Real-World Dataset; [Optional] Practice Querying Real-World Datasets (IBM Db2)


* **Graded Assessment:**
* Final Exam (Comprehensive Graded Assessment on the Chicago Datasets & Course Concepts)



---

### Module 6: Bonus Module — Advanced SQL for Data Engineers

**Focus:** Mastering production database programmability, transaction integrity, and explicit multi-table `JOIN` syntax (required for Data Engineering learners; optional for Data Analyst/Data Science learners).

* **Key Learning Objectives:**
* Create, query, and drop virtual tables using SQL **Views** to simplify complex queries and restrict data exposure.
* Author and invoke reusable **Stored Procedures** to encapsulate server-side SQL logic.
* Enforce data integrity using **ACID Transactions** (`BEGIN`, `COMMIT`, `ROLLBACK`).
* Combine records across normalized tables using explicit join clauses (`INNER JOIN`, `LEFT OUTER JOIN`, `RIGHT OUTER JOIN`, `FULL OUTER JOIN`).


* **Core Lessons & Labs:**
* Views, Stored Procedures, and ACID Transactions
* Join Overview, Inner Join, and Outer Joins
* **Hands-on Labs:** Using Views; Stored Procedures; Committing and Rolling Back a Transaction; Joins
* Reference Materials: SQL Cheat Sheets (Views, Stored Procedures & Transactions; `JOIN` Statements)
