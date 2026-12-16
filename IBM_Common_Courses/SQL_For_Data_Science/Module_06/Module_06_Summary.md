## Module 06 

**Module 6: Bonus Module — Advanced SQL for Data Engineers** (from *Databases and SQL for Data Science with Python*) introduces database programmability, transaction integrity, and explicit multi-table join operations required for production data engineering workflows (optional for the Data Analyst and Data Science tracks).

### 1. Database Views, Stored Procedures & ACID Transactions

* **Views:** Covers creating, querying, and dropping virtual tables (`CREATE VIEW`) to encapsulate complex `SELECT` statements, simplify downstream reporting, and restrict column-level access to underlying base tables.
* **Stored Procedures:** Explores authoring and invoking reusable server-side SQL routines (`CREATE PROCEDURE` / `CALL`) to standardize repetitive data operations and reduce network overhead.
* **ACID Transactions:** Examines Atomicity, Consistency, Isolation, and Durability properties, demonstrating how to group multi-step data modifications and safeguard database state using `BEGIN`, `COMMIT`, and `ROLLBACK`.
* **Applied Practice:** Reinforced through **Hands-on Lab: Using Views**, **Hands-on Lab: Stored Procedures**, and **Hands-on Lab: Committing and Rolling Back a Transaction**, supported by a dedicated cheat sheet and practice quiz.

### 2. Explicit Multi-Table JOIN Statements

* **Join Types & Syntax:** Builds beyond implicit `WHERE`-clause joins to cover explicit `JOIN ... ON` syntax across normalized relational schemas.
* **Inner & Outer Joins:** Distinguishes matching records via `INNER JOIN` from unmatched record preservation using `LEFT OUTER JOIN`, `RIGHT OUTER JOIN`, and `FULL OUTER JOIN`.
* **Applied Practice:** Practiced in **Hands-on Lab: Joins**, accompanied by a `JOIN` Statements cheat sheet and practice quiz.
