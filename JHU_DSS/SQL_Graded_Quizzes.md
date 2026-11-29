The four quizzes cover foundational relational database concepts, SQL querying, and connecting R to relational databases (aligned with the IBM Data Science / R database curriculum).

### 1. R Data Persistence & Relational Concepts

* **R Storage & Internals:** Updating data frames in memory and saving to binary format (`.rds`/`.Rda`) is the simplest workflow; `load()` restores multiple objects from `.Rda` files, and `.Machine` stores host-level numerical limits.
* **R-to-RDBMS Mapping:** An R variable maps to a database **column (attribute)**. R logical values (`TRUE`/`FALSE`) typically map to a single-character (`CHAR(1)`) column when exchanged with standard SQL database servers.
* **Value of SQL with R:** Pairing R with a relational query engine optimizes extracting targeted data subsets even when data originates outside a persistent database server.

### 2. Relational Database Theory & DDL/DML

* **Schema & Integrity:** A database is a logically coherent collection of data. Entities map to tables, entity attributes become **columns**, primary keys uniquely identify each **row**, and **declarative referential integrity** enforces parent-child relationships between tables via primary and foreign keys.
* **SQL Sublanguages:**
* **DDL (Data Definition Language):** Defines schema structure (`CREATE TABLE`, `ALTER TABLE ... ALTER COLUMN ... SET DATA TYPE`).
* **DML (Data Manipulation Language):** Reads and modifies row data (`SELECT`, `INSERT`, `UPDATE`, `DELETE`).



### 3. SQL Querying, Aggregation & Multi-Table Joins

* **Filtering & Sorting:** `WHERE` filters rows using operators (`>=`, `<=`, `=`) and wildcards (`LIKE 'B%'`), while `ORDER BY` sorts the final result set.
* **Grouping & Aggregates:** Functions like `MIN()`, `MAX()`, and `SUM() AS alias` compute summary metrics across rows. `GROUP BY` partitions rows for per-group aggregation, and `HAVING` filters those grouped results. Date subtraction (`Current_Date - RescueDate`) calculates elapsed time.
* **Subqueries & Joins:** Scalar subqueries (`WHERE SALARY = (SELECT MAX(SALARY) ...)`) filter against aggregated values, `IN` matches multi-row subquery results, implicit joins match foreign keys to primary keys (`WHERE E.DEPT_ID_DEP = D.DEP_ID`), and unjoined tables produce a Cartesian product.

### 4. R Database Connectivity (`RODBC` & `RJDBC`)

* **Architecture:** R database packages fall into two main categories: **ODBC** (`RODBC`) and **DBI**-based packages (`DBI`, `RJDBC`, etc.). The **ODBC Driver Manager** provides platform-specific driver routing, while tools like IBM InfoSphere Data Architect visualize schemas via ER diagrams.
* **Setup & Metadata Workflow:**
* **ODBC (`RODBC`):** Install the OS-level database ODBC driver first before configuring a DSN or connecting from R. Use `sqlTables()` to inspect database tables and their structural attributes.
* **JDBC (`RJDBC`):** Load the package with `library(RJDBC)` first before initializing the JDBC driver object and opening a connection.
