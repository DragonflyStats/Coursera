The correct options by option number (top to bottom) and brief explanations for each question are listed below:

* **Question 1: Option 1** (`A results set`)
* Executing a `SELECT` query returns a results set (or result set) containing the matching rows and columns.


* **Question 2: Option 1** (`DELETE FROM CUSTOMERS WHERE COUNTRY = ‘ITALY’`)
* Deleting specific records uses `DELETE FROM <table_name> WHERE <condition>`, using `=` rather than `IS` for value comparison.


* **Question 3: Option 3** (`A relational table`)
* A primary key uniquely identifies each record (row) within a relational table.


* **Question 4: Option 3** (`The basic categories of the SQL language based on functionality.`)
* SQL commands are categorized by function into DDL (defining schema/structure) and DML (manipulating/querying data).


* **Question 5: Option 1** (`SELECT City, count(City) FROM Teachers GROUP BY City`)
* Counting records per category requires pairing the aggregate function `COUNT()` with `GROUP BY City`.


* **Question 6: Option 1** (`WHERE Pages >= 450 and pages <= 600`)
* Filtering rows within an inclusive numeric range uses a `WHERE` clause with `>=` and `<=` (or `BETWEEN 450 AND 600`).


* **Question 7: Option 3** (`SELECT MIN(SALARY) FROM EMPLOYEES`)
* The SQL aggregate function `MIN()` retrieves the smallest value in a numeric column.


* **Question 8: Option 3** (`SELECT FIRST_NAME FROM EMPLOYEES WHERE SALARY = ( SELECT MAX(SALARY) FROM EMPLOYEES )`)
* A scalar subquery in the `WHERE` clause finds the maximum salary first and then matches the employee(s) earning that amount.


* **Question 9: Option 1** (`True`)
* A database cursor is a control structure used to traverse and fetch records from a result set row by row.


* **Question 10: Option 4** (`Table name`)
* Establishing a database connection requires connection credentials and server/database identifiers (host, database name, username, password), whereas specific table names are only referenced later inside SQL queries.
