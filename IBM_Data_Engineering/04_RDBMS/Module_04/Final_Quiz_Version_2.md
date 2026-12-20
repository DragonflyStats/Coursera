# Final Exam (Practice / Alternate Version): Introduction to Relational Databases (RDBMS)

This comprehensive assessment evaluates core relational database concepts across the course, covering data types, cloud database service models, three-tier DBMS architecture, PostgreSQL NoSQL capabilities, Entity-Relationship Diagrams (ERDs), IBM Db2 analytic features, foreign keys, indexing, constraints, database partitioning, MySQL and PostgreSQL administration tools (`MySQL Workbench`, `phpMyAdmin`, `mysqldump`, `pgAdmin`), and materialized views.

## Summary of Answers

* **Question 1:** **A** — Columns
* **Question 2:** **D** — Platform as a Service (PaaS)
* **Question 3:** **D** — Database storage, application server, and user interface
* **Question 4:** **B** — `JSON`
* **Question 5:** **A** — The ERD model helps you to define entities and their attributes, map them to tables, and identify the relationships between the tables.
* **Question 6:** **C** — Column Store
* **Question 7:** **C** — It defines the relationship between tables
* **Question 8:** **A** — When a table is regularly accessed using a `SELECT` statement, but rows insert/update/delete scenarios are rare.
* **Question 9:** **C** — Domain constraint
* **Question 10:** **D** — For optimizing queries for data warehousing with large volumes of data
* **Question 11:** **A** — `MySQL Workbench`
* **Question 12:** **A, C, & D** — Use the `CREATE DATABASE` command from a command line interface; Use `phpMyAdmin` (GUI tool); Use an API call
* **Question 13:** **A** — It backs up a database to the `employeebackup.sql` file containing all of the statements needed to recreate the contents of the database
* **Question 14:** **C** — `pgAdmin`
* **Question 15:** **B** — The materialized view stores the data, so if you need to use the most current data, you should refresh the view first

---

### Question 1

*In a relational database table, each column (attribute) is assigned a specific data type—such as `INT`, `VARCHAR`, `BOOLEAN`, or `DATE`—to enforce what kind of values can be stored in every cell of that column.*

**Data types define the type of data that can be stored in which part of a database table?**

* **A.** **Columns** *(Correct)*
* **B.** Schemas
* **C.** Index
* **D.** Rows

---

### Question 2

*The growth of cloud databases has been driven primarily by Database-as-a-Service (DBaaS) offerings under the Platform as a Service (PaaS) model, where cloud providers manage the underlying hardware, operating system, and database engine maintenance.*

**The surge in popularity of cloud databases over the past decade results from which cloud service model?**

* **A.** Software-as-a-Service (SaaS)
* **B.** Infrastructure as a Service (IaaS)
* **C.** Commercial databases
* **D.** **Platform as a Service (PaaS)** *(Correct)*

---

### Question 3

*A standard three-tier DBMS architecture separates responsibilities into three layers: the data tier (database storage), the logic/middle tier (application server), and the presentation tier (user interface).*

**Which of the following are the three tiers of a three-tier architecture database management system (DBMS)?**

* **A.** Database server, user interface, and network
* **B.** Database storage, API, and user interface
* **C.** Database server, middleware, and application server
* **D.** **Database storage, application server, and user interface** *(Correct)*

---

### Question 4

*PostgreSQL bridges relational and NoSQL workloads by natively supporting `JSON` (and `JSONB`) for storing structured, hierarchical data (alongside `HSTORE` for flat, non-hierarchical key-value pairs).*

**Which NoSQL functionality does PostgreSQL help to store hierarchical data?**

* **A.** Objects
* **B.** **`JSON`** *(Correct)*
* **C.** `EDB`
* **D.** `HSTORE`

---

### Question 5

*Entity-Relationship Diagrams (ERDs) provide a visual blueprint for relational database design by defining entities and their attributes, mapping them to database tables, and depicting primary-to-foreign key relationships.*

**What is the purpose of the Entity Relationship Diagram (ERD) model?**

* **A.** **The ERD model helps you to define entities and their attributes, map them to tables, and identify the relationships between the tables.** *(Correct)*
* **B.** The ERD model helps you map data types to existing columns and rows.
* **C.** The ERD model helps you to design a database with a single table.
* **D.** The ERD model helps you define the data in each table row.

---

### Question 6

*IBM Db2's Column Store organizes data vertically by column rather than by row, enabling analytic queries to read only the specific columns needed and drastically reducing I/O overhead.*

**Which of the following Db2 features helps to improve performance and reduce overheads for analytic workloads by directing queries to specific columns?**

* **A.** Data Skipping
* **B.** The Common SQL Engine
* **C.** **Column Store** *(Correct)*
* **D.** Machine Learning Algorithms

---

### Question 7

*A foreign key establishes and enforces referential integrity between two tables by referencing the primary key (or a unique key) in a parent table, thereby defining the relationship between them.*

**What is the function of a foreign key?**

* **A.** It is a unique value that identifies a table
* **B.** It is a unique value in a table
* **C.** **It defines the relationship between tables** *(Correct)*
* **D.** It is used to access a row of data in a table

---

### Question 8

*Indexes accelerate read (`SELECT`) operations but add overhead whenever data is written (`INSERT`, `UPDATE`, `DELETE`); therefore, indexing is ideal for read-heavy tables with infrequent modifications.*

**In the given options, the situation best suited for indexing is:**

* **A.** **When a table is regularly accessed using a `SELECT` statement, but rows insert/update/delete scenarios are rare.** *(Correct)*
* **B.** With a table that often has rows inserted or updated
* **C.** When the database contains unstructured data
* **D.** When you need to delete the data

---

### Question 9

*A domain constraint enforces domain integrity by restricting the permissible data types, formats, or range of values accepted for a given column/attribute.*

**Which constraint specifies the permissible values for a given attribute?**

* **A.** Semantic integrity constraint
* **B.** Entity integrity constraint
* **C.** **Domain constraint** *(Correct)*
* **D.** Unique constraint

---

### Question 10

*Database partitioning splits very large databases or tables into smaller, more manageable subsets, which is particularly valuable for optimizing query performance and manageability in large-scale data warehousing environments.*

**In which situation is it most appropriate to partition a database?**

* **A.** When it’s necessary to store user access permissions in a table
* **B.** When an instance requires both user schemas and system schemas
* **C.** When there are many tables in an instance
* **D.** **For optimizing queries for data warehousing with large volumes of data** *(Correct)*

---

### Question 11

*`MySQL Workbench` is a unified visual desktop tool designed for SQL development, administration, visual database design, and ERD modeling.*

**Which MySQL tool can you use to visually design a MySQL database?**

* **A.** **`MySQL Workbench`** *(Correct)*
* **B.** `mysqladmin`
* **C.** `phpMyAdmin`
* **D.** `mysql`

---

### Question 12

*You can create a new MySQL database using the `CREATE DATABASE` SQL statement via CLI, graphically through web tools like `phpMyAdmin`, or programmatically via an API call. (`CREATE TABLE` creates a table inside an existing database, not the database itself.)*

**Which of the following options enables you to create a MySQL database? [Select all that apply]**

* **A.** **Use the `CREATE DATABASE` command from a command line interface** *(Correct)*
* **B.** Use the `CREATE TABLE` command from a command line interface
* **C.** **Use `phpMyAdmin` (GUI tool)** *(Correct)*
* **D.** **Use an API call** *(Correct)*

---

### Question 13

*`mysqldump` performs a logical backup of a MySQL database by outputting all SQL DDL and DML statements required to recreate the tables and reload the data into the redirected output file (`employeebackup.sql`).*

**What does the following command do?**

```bash
mysqldump -u root employees > employeebackup.sql

```

* **A.** **It backs up a database to the `employeebackup.sql` file containing all of the statements needed to recreate the contents of the database** *(Correct)*
* **B.** It exports the contents from the employee's table file into the `employeebackup.sql` file
* **C.** It runs all of the SQL statements in the `employeebackup.sql` backup file to recreate the objects and restore the data in the destination database
* **D.** It imports the contents of the employee's CSV file into an existing table in the database

---

### Question 14

*`pgAdmin` is the official open-source graphical administration tool for PostgreSQL and includes a built-in ERD Tool capable of reverse-engineering diagrams from existing databases as well as generating DDL scripts.*

**Which of the following programs contains an ERD tool that you can use to create an ERD for an existing database?**

* **A.** PostgresSQL
* **B.** `phpAdmin`
* **C.** **`pgAdmin`** *(Correct)*
* **D.** `MySQL`

---

### Question 15

*Unlike standard virtual views, a materialized view physically caches and stores its query result set on disk; therefore, it does not automatically reflect subsequent changes to base tables and must be manually refreshed (`REFRESH MATERIALIZED VIEW`) when up-to-date data is needed.*

**Why would you refresh a materialized view in a PostgreSQL database before you use it?**

* **A.** The materialized view only stores the data in memory, so it needs to be refreshed to reflect current data
* **B.** **The materialized view stores the data, so if you need to use the most current data, you should refresh the view first** *(Correct)*
* **C.** Refreshing a materialized view increases performance
* **D.** You need to refresh a materialized view so you can edit the data
