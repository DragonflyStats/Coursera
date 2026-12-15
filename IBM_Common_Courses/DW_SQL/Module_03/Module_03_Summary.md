The Intermediate SQL module expands query capabilities to refine result sets, compute aggregate and scalar values using built-in functions, write nested queries, and retrieve data across multiple tables.

1. Refining Result Sets
String Patterns (LIKE): Filters text data using wildcard characters—% matches zero or more characters, and _ matches a single character (e.g., WHERE name LIKE 'A%').

Ranges & Sets (BETWEEN, IN):

BETWEEN ... AND ... filters values within an inclusive range (e.g., WHERE salary BETWEEN 40000 AND 60000).

IN (...) matches values against an explicit list (WHERE dept_id IN (1, 3, 5)).

Sorting (ORDER BY): Sorts query output in ascending (ASC, default) or descending (DESC) order across one or more columns.

Grouping (GROUP BY & HAVING):

GROUP BY aggregates rows sharing common values into summary groups.

HAVING filters grouped results after aggregation (unlike WHERE, which filters individual rows before grouping).

2. Built-in Database Functions
Aggregate Functions: Perform calculations across multiple rows to return a single summary value: COUNT(), SUM(), AVG(), MIN(), and MAX().

Scalar & String Functions: Operate on individual row values—such as ROUND(), LENGTH(), UCASE() / UPPER(), and LCASE() / LOWER().

Date and Time Functions: Extract components or calculate intervals from date/time columns—including YEAR(), MONTH(), DAY(), DAYOFWEEK(), CURRENT_DATE, and date arithmetic functions (such as DATEDIFF() or adding intervals).

3. Sub-Queries and Nested SELECTs
Nested Queries: Embeds an inner SELECT statement inside an outer query to resolve dynamic conditions (such as comparing rows against a calculated AVG()).

Placement Contexts:

In WHERE: Filters rows based on the result of a sub-query (WHERE salary > (SELECT AVG(salary) FROM employees)).

In Column Lists (Scalar Sub-queries): Evaluates a single value per row in the SELECT clause.

In FROM (Derived Tables): Treats the sub-query output as a temporary inline table alias for the outer query.

4. Working with Multiple Tables
Sub-queries Across Tables: Filters records in one table using keys retrieved from another table (WHERE dept_id IN (SELECT dept_id FROM departments WHERE location = 'Dublin')).

Implicit Joins (WHERE clause): Combines rows from multiple tables by matching primary and foreign keys in the WHERE condition (SELECT * FROM employees E, departments D WHERE E.dept_id = D.dept_id), using table aliases to prevent column ambiguity.
