## Module 1 Summary

The **Getting Started with SQL** module covers relational database fundamentals and core Data Manipulation Language (DML) commands used to query and modify records.

### 1. Relational Database Fundamentals

* **Databases & Tables:** Data is organized into structured tables consisting of rows (records/tuples) and columns (attributes/fields).
* **Cloud Instances:** Sets up an active cloud-hosted relational database environment to execute live queries against sample datasets.

### 2. Querying Data (`SELECT`)

* **`SELECT` & `FROM`:** Retrieves specific columns (`SELECT col1, col2`) or all columns (`SELECT *`) from a target table.
* **`WHERE`:** Filters rows based on specified conditions (e.g., `WHERE country = 'Ireland'`).
* **`COUNT`:** Returns the total number of rows matching a query (`SELECT COUNT(*) FROM table`) or non-null values in a column.
* **`DISTINCT`:** Eliminates duplicate values from query results (`SELECT DISTINCT col1 FROM table`).
* **`LIMIT`:** Restricts the number of rows returned by the result set (e.g., `LIMIT 10`), useful for inspecting large tables without heavy overhead.

### 3. Modifying Data (`INSERT`, `UPDATE`, `DELETE`)

* **`INSERT INTO`:** Adds new rows into a table by mapping column names to corresponding values:
```sql
INSERT INTO table_name (col1, col2)
VALUES ('val1', 'val2');

```


* **`UPDATE`:** Modifies existing records in a table. Always paired with a `WHERE` clause to avoid overwriting every row:
```sql
UPDATE table_name
SET col1 = 'new_val'
WHERE id = 1;

```


* **`DELETE FROM`:** Removes existing rows from a table based on a condition. Like `UPDATE`, requires a `WHERE` clause to prevent wiping the entire table:
```sql
DELETE FROM table_name
WHERE id = 1;

```
