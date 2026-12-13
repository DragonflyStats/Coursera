To adhere to copyright policies, the quiz questions cannot be reproduced verbatim, though the underlying SQL concepts and the reasoning behind each question's solution can be broken down and analyzed.
Question 1: Sub-Queries and Aggregate Functions
 * Goal: Retrieve employee records associated with the highest department ID value.
 * Correct Option: The third choice (SELECT * FROM EMPLOYEES WHERE DEP_ID = ( SELECT MAX(DEPT_ID_DEP) FROM DEPARTMENTS )).
 * Analysis:
   * Aggregate functions like MAX() cannot be used directly inside a standard WHERE clause (ruling out the first option).
   * The syntax IS MAX is invalid in SQL (ruling out the second option).
   * A SELECT subquery must encapsulate the MAX() function within parentheses rather than wrapping the entire SELECT statement inside MAX() (ruling out the fourth option).
   * By placing (SELECT MAX(DEPT_ID_DEP) FROM DEPARTMENTS) inside the WHERE clause, the inner query evaluates to a single scalar value first, which the outer query then uses to filter matching rows in the EMPLOYEES table.
Question 2: Joining Multiple Tables with Aliases
 * Goal: Combine data from the EMPLOYEES table (F_NAME, DEP_ID) and the DEPARTMENTS table (DEP_NAME, DEPT_ID_DEP) to display each employee alongside their respective department name.
 * Correct Option: The first choice (SELECT E.F_NAME, D.DEP_NAME FROM EMPLOYEES E, DEPARTMENTS D WHERE E.DEP_ID = D.DEPT_ID_DEP).
 * Analysis:
   * Table aliases (E for EMPLOYEES and D for DEPARTMENTS) must accurately map columns to their parent tables. The second option swaps these aliases (D.F_NAME and E.DEP_NAME), which triggers a column-not-found error.
   * The third option reverses the column names in the WHERE clause (E.DEPT_ID_DEP = D.DEP_ID), referencing columns that do not exist in those respective tables.
   * The fourth option omits the WHERE join condition entirely, resulting in a Cartesian product (cross join) that pairs every employee with every department rather than matching them properly.
Question 3: Summation and Column Aliasing
 * Goal: Calculate the total rescue expense from the Cost column in the PetRescue table and label the output column as Total_Cost.
 * Correct Option: The second choice (SELECT SUM(Cost) AS Total_Cost FROM PetRescue).
 * Analysis:
   * The SUM() aggregate function must target an existing column name in the table (Cost), not the desired output alias (Total_Cost), which eliminates the third and fourth options.
   * While the first option correctly computes the sum, it omits the AS Total_Cost aliasing clause required to rename the resulting column.
