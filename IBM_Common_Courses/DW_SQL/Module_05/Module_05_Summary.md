The **Advanced SQL for Data Engineers** module covers database programmability, transaction management, and explicit relational join operations used in production data engineering pipelines.

### 1. Views

* **Virtual Tables (`CREATE VIEW`):** Encapsulates complex `SELECT` queries into reusable virtual tables without physically duplicating underlying storage.
* **Security & Abstraction:** Simplifies repeated downstream queries and restricts user access to sensitive columns by exposing only curated projections.

### 2. Stored Procedures

* **Server-Side Routines (`CREATE PROCEDURE`):** Compiles and stores reusable blocks of SQL logic directly inside the database engine, executed via `CALL procedure_name()`.
* **Parameters & Performance:** Accepts `IN`, `OUT`, and `INOUT` parameters to drive dynamic logic, reducing network round-trips between client applications and the database server.

### 3. ACID Transactions

* **ACID Properties:** Ensures reliable database operations through **Atomicity** (all-or-nothing execution), **Consistency** (valid state transitions), **Isolation** (concurrent transaction separation), and **Durability** (permanent persistence after commit).
* **Transaction Control (`TCL`):** Groups multiple DML statements into an indivisible unit of work:
* `BEGIN` / `START TRANSACTION`: Initiates a transaction block.
* `COMMIT`: Permanently saves all changes made within the transaction.
* `ROLLBACK`: Reverts all uncommitted changes if an error or constraint violation occurs.



### 4. Explicit `JOIN` Operations

* **`INNER JOIN`:** Returns only rows where matching key values exist in both tables.
* **`LEFT OUTER JOIN` (`LEFT JOIN`):** Returns all rows from the left table and matched rows from the right table, filling unmatched right-side columns with `NULL`.
* **`RIGHT OUTER JOIN` (`RIGHT JOIN`):** Returns all rows from the right table and matched rows from the left table, filling unmatched left-side columns with `NULL`.
* **`FULL OUTER JOIN`:** Returns all rows when a match exists in either the left or right table, padding non-matching sides with `NULL` values (emulated via `UNION` of `LEFT` and `RIGHT` joins in engines like MySQL).
