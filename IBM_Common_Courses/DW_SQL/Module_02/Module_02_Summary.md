## Module 02 Summary

The **Introduction to Relational Databases and Tables** module covers relational database architecture, the distinction between Data Definition Language (DDL) and Data Manipulation Language (DML), and commands for creating, modifying, and removing database tables.

### 1. Relational Database Concepts

* **Relational Model:** Data is structured into relations (tables) composed of rows (tuples) and columns (attributes), reducing redundancy and maintaining data integrity.
* **Keys & Relationships:**
* **Primary Key:** A column (or set of columns) that uniquely identifies each row in a table.
* **Foreign Key:** A column in one table that references the Primary Key of another table, establishing links between tables.



### 2. SQL Statement Categories: DDL vs. DML

* **Data Definition Language (DDL):** Defines, alters, and removes database objects such as tables (`CREATE`, `ALTER`, `TRUNCATE`, `DROP`).
* **Data Manipulation Language (DML):** Reads and modifies the data stored inside those objects (`SELECT`, `INSERT`, `UPDATE`, `DELETE`).

### 3. Creating & Loading Tables (`CREATE TABLE`)

* **`CREATE TABLE`:** Defines a new table's schema by specifying column names, data types (such as `INT`, `VARCHAR`, `CHAR`, `DATE`, `DECIMAL`), and constraints (`PRIMARY KEY`, `NOT NULL`):
```sql
CREATE TABLE authors (
    author_id CHAR(2) PRIMARY KEY NOT NULL,
    lastname VARCHAR(15) NOT NULL,
    firstname VARCHAR(15) NOT NULL,
    country CHAR(2)
);

```


* **SQL Scripts & Cloud Setup:** Executes batch `.sql` scripts to create schemas and populate tables on cloud-hosted database instances (MySQL and IBM Db2).

### 4. Modifying & Removing Tables (`ALTER`, `TRUNCATE`, `DROP`)

* **`ALTER TABLE`:** Modifies an existing table's structure—adding columns, dropping columns, or changing column data types and constraints:
```sql
ALTER TABLE authors
ADD COLUMN telephone_number BIGINT;

```


* **`TRUNCATE TABLE`:** Deletes all rows from a table rapidly while preserving the table's structure and column definitions for future use:
```sql
TRUNCATE TABLE authors;

```


* **`DROP TABLE`:** Permanently deletes the entire table, including all its data, schema, and associated indexes, from the database:
```sql
DROP TABLE authors;

```
