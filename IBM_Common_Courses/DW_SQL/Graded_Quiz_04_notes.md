Question 1/5 (from Image 1)
 * Extracted Text: "A stored procedure can:"
   * Options:
     * Be written in different languages
     * Accept information
     * Return results
     * All of the above
 * Analysis: All of the above. Depending on the RDBMS (such as Db2, PostgreSQL, or SQL Server), stored procedures can be written in SQL PL/PL/pgSQL as well as external languages like C, Java, or Python; they accept IN parameters and return OUT parameters or result sets.
Question 2/5 (from Image 4)
 * Extracted Text: "What does ACID stand for?"
   * Options:
     * Atomic, Consistent, Isolated, Durable
     * Alternative, Creative, Isolated, Durable
     * Atomic, Consistent, Initiated, Duplicated
     * Asynchronous, Complete, Individual, Direct
 * Analysis: Atomic, Consistent, Isolated, Durable. These are the four standard database transaction properties guaranteeing data validity despite errors or power failures.
Question 3/5 (from Image 3)
 * Extracted Text: "Which of the following SQL statements will create a view named EMP_VIEW with an employee’s First name, last name, and ID, based on the EMPLOYEES tables?"
   * Options:
     * CREATE VIEW EMP_VIEW (EMP_ID, FIRSTNAME, LASTNAME) AS SELECT EMP_ID, F_NAME, L_NAME FROM EMPLOYEES;
     * CREATE VIEW EMP_VIEW (EMP_ID, FIRSTNAME, LASTNAME) FROM EMPLOYEES;
     * CREATE VIEW EMP_VIEW (EMP_ID, FIRSTNAME, LASTNAME) AS SELECT EMP_ID, F_NAME, L_NAME;
     * NEW VIEW EMP_VIEW (EMP_ID, FIRSTNAME, LASTNAME) AS SELECT EMP_ID, F_NAME, L_NAME FROM EMPLOYEES;
 * Analysis: Option 1 (CREATE VIEW EMP_VIEW ... AS SELECT ... FROM EMPLOYEES;). Option 2 omits AS SELECT, Option 3 omits the FROM EMPLOYEES clause, and Option 4 uses invalid NEW VIEW syntax instead of CREATE VIEW.
Question 4/5
 * (Note: Question 4/5 was not included in the uploaded screenshots.)
Question 5/5 (from Image 2)
 * Extracted Text: "You are developing an application that helps users transfer money from one bank account to another. In tests, the source account is debited, but the target account is not credited. Which of the following SQL commands undoes all the changes made during the transfer to leave the database in a stable state?"
   * Options:
     * ROLLBACK
     * COMMIT
     * BEGIN
     * DROP
 * Analysis: ROLLBACK. ROLLBACK reverts all uncommitted changes made during the current transaction, restoring the database to its prior consistent state (enforcing atomicity). COMMIT permanently saves changes, BEGIN starts a transaction, and DROP deletes database objects.
