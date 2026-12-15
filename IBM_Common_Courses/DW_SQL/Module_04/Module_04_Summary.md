## Module 04 Summary

The **Working with Real-World Data Sets, Final Project & Exam** module applies querying, schema inspection, and multi-table analysis techniques to public datasets from the City of Chicago.

### 1. Working with Real-World Datasets

* **Public Data Ingestion:** Loads external `.csv` files—specifically Chicago Socioeconomic Indicators (Census data), Chicago Public Schools, and Chicago Crime datasets—into relational database tables.
* **Data Cleaning Considerations:** Handles real-world formatting quirks during import and querying, including special characters in column headers, mixed-case identifiers, `NULL` or missing values, and spaces in column names (requiring double-quote or backtick escaping).

### 2. Inspecting Database Catalogs & Metadata

* **System Catalog Queries:** Queries database metadata tables (`INFORMATION_SCHEMA.TABLES` and `INFORMATION_SCHEMA.COLUMNS` in MySQL/SQLite, or `SYSCAT.TABLES` and `SYSCAT.COLUMNS` in IBM Db2) to programmatically discover table names, column counts, data types, and nullability without manual browsing.

### 3. Applied Exploratory Data Analysis (Final Project)

* **Cross-Dataset SQL Queries:** Combines aggregation (`COUNT`, `AVG`, `MAX`), pattern matching (`LIKE`), grouping (`GROUP BY`, `HAVING`), sorting (`ORDER BY`, `LIMIT`), and sub-queries across the three Chicago tables to answer analytical questions—such as correlating community hardship indexes with school safety scores and crime incident frequencies.
