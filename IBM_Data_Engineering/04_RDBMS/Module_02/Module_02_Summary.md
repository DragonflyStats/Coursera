##  **Module 2: Using Relational Databases** 

### Module 2 Overview: Using Relational Databases

Module 2 transitions from conceptual database theory into practical SQL implementation and structural design. It covers the core SQL statement categories used to define and manipulate data, walks through creating and modifying tables, introduces data movement utilities for loading real-world datasets, and establishes how database objects, keys, indexes, constraints, and normalization work together to maintain data integrity and reduce redundancy.

---

### 1. Types of SQL Statements: DDL vs. DML

The module begins by categorizing SQL statements based on their operational purpose:

* **Data Definition Language (DDL):** Used to define, modify, and remove the structural schema of database objects rather than the data inside them. Core DDL commands include `CREATE TABLE`, `ALTER`, `DROP`, and `TRUNCATE`.
* **Data Manipulation Language (DML):** Used to query, insert, update, and delete the actual data records stored inside database tables.



---

### 2. Creating, Modifying, and Loading Data into Tables

Learners move directly into building table structures and populating them with data:

* **Creating Tables (`CREATE TABLE`):** Defining table names, column names, appropriate data types, and table-level specifications.
* **Altering and Removing Tables (`ALTER`, `DROP`, `TRUNCATE`):**
* `ALTER`: Modifies an existing table's structure (e.g., adding or modifying columns).
* `DROP`: Completely removes a table definition and all its data from the database.
* `TRUNCATE`: Rapidly empties all rows from a table while preserving the underlying table structure for future use.


* **Data Movement Utilities & Loading Data:** Rather than inserting rows one by one, RDBMS platforms provide dedicated import/export and data-loading utilities to populate tables efficiently from external sources (such as CSV files or SQL scripts).
* **Hands-on Practice:** Creating tables and loading data in **Datasette**, as well as an optional IBM Cloud lab focusing on creating tables and loading data in **IBM Db2**.

---

### 3. Database Objects, Hierarchy, and Schemas

The second component of Module 2 examines how RDBMS platforms organize objects hierarchically:

* **Schemas and Hierarchy:** Understanding how databases group logical objects (tables, views, indexes, constraints) into schemas to keep user objects organized and isolated.
* **Primary Keys and Foreign Keys:**
* **Primary Key:** A unique identifier for each row in a table.
* **Foreign Key:** A column (or set of columns) that references a primary key in a parent table, enforcing referential integrity across related tables.


* **Overview of Indexes:** Exploring how indexes speed up data retrieval and query execution across large tables.

---

### 4. Normalization and Relational Model Constraints

To ensure databases remain accurate, reliable, and efficient over time, Module 2 focuses heavily on structural discipline:

* **Normalization:** The process of structuring tables to eliminate redundant data and prevent update, insertion, and deletion anomalies. For example, separating repeating line-item details (such as `product_id`, `quantity`, and `price` into a `sales_detail` table) from header-level metadata (such as `transaction_id`, `transaction_date`, `transaction_time`, `sales_outlet_id`, `staff_id`, and `customer_id` in `sales_transaction`).


* **Advanced Relational Model Constraints:** Implementing rules at the database level to enforce data accuracy and consistency automatically.
* **Hands-on Practice:** Applying normalization, keys, and constraints inside a relational database (both in the core lab and in an optional **IBM Db2** lab).

---

### 5. Related Administration Topics in Your Notebook (Backup & Restore)

*(Note: Your notebook also contains Module 2 materials from the companion **IBM Relational Database Administration (DBA)** course covering **Back Up and Restore Databases**.)*
If you are also reviewing the DBA course's Module 2, the key concepts covered include:

* **Scheduled / Automated Backups:** Automating backups to run during off-peak hours minimizes performance impact on end users.


* **Hot (Online) Backups:** Performed while the database remains online and operational, ensuring continuous availability in 24/7 environments.


* **Point-in-Time Recovery (PITR):** Enabling continuous transaction logging (such as write-ahead logging or binary logging) is the essential first step so changes can be rolled forward after restoring a full backup.


* **Differential vs. Incremental Backups:** Differential backups capture all changes since the last *full* backup, whereas incremental backups capture only changes since the last backup of *any type*.


* **Restore Readiness:** Validating that backup files are uncorrupted and maintaining a tested, functional restore plan are critical for guaranteed recovery.


* **Platform Utilities:** Performing logical backups and restores using CLI tools such as `mysqldump` in MySQL and `\i` / pgAdmin backups in PostgreSQL.



---

### Coursework & Assessments in Module 2

* **Hands-on Labs:**
* Create Tables and Load Data in Datasette
* Normalization, Keys, and Constraints in Relational Database
* *(Optional)* Obtain IBM Cloud Feature Code, Activate Trial Account, Create Db2 Service Instance, Create Tables and Load Data in Db2, and Normalization/Keys/Constraints with Db2


* **Quizzes:**
* *Creating Tables and Loading Data* (Practice & Graded)
* *Designing Keys, Indexes, and Constraints* (Practice & Graded)
