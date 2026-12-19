## Module 1

* This 10-question practice quiz covers subquery execution order, performance trade-offs between joins and subqueries, SQL aliases, INNER, LEFT, RIGHT, FULL OUTER, and Cartesian (CROSS) joins, and combining result sets with UNION. 

* It comes from Module 3: Subqueries and Joins in SQL of the University of California, Davis (UC Davis) Coursera course SQL for Data Science (part of the Learn SQL Basics for Data Science Specialization).

------------------------------------------------------------------
Here are the answers and brief explainers for **Module 3 Quiz** (*Subqueries and Joins in SQL*), with options labeled **A, B, C, D** and an answer key summary at the bottom.

### **Question 1**

**Which of the following statements is true regarding subqueries?**

* **A.** Subqueries always process the innermost query first and the work outward.
* **B.** Subqueries always process the outermost query first and the work inward.
* **C.** Subqueries will process whichever query you indicate for them to process first.

**Correct Answer:** **A**
**Explainer:** SQL evaluates nested queries from the inside out—the innermost subquery executes first and passes its result set to the outer query.

---

### **Question 2**

**If you can accomplish the same outcome with a join or a subquery, which one should you always choose?**

* **A.** A join because they are always faster
* **B.** Joins are usually faster, but subqueries can be more reliable, so it depends on your situation.
* **C.** A subquery because they are always faster
* **D.** Whichever one you understand better and can write faster.

**Correct Answer:** **B**
**Explainer:** While joins are generally faster and preferred for performance, neither is universally better in every case—subqueries can sometimes be clearer or more reliable depending on the logic and data structure.

---

### **Question 3**

**The following diagram is a depiction of what type of join?**

* **A.** Full Outer Join
* **B.** Right Join
* **C.** Left Join
* **D.** Inner Join

**Correct Answer:** *Diagram not included in your paste—match the shaded Venn diagram circles:*

* **Full Outer Join (A):** Both circles completely shaded (all rows from both tables).
* **Right Join (B):** Entire right circle shaded (plus the overlapping middle).
* **Left Join (C):** Entire left circle shaded (plus the overlapping middle).
* **Inner Join (D):** Only the overlapping center section shaded (matching rows only).

---

### **Question 4**

**Select which of the following statements are true regarding inner joins. (Select all that apply.)**

* **A.** Inner joins retrieve all matching and nonmatching rows from a table
* **B.** Inner joins are one of the most popular types of joins use
* **C.** Performance will most likely worsen with the more joins you make
* **D.** There is no limit to the number of table you can join with an inner join.

**Correct Answers:** **B, C, D**
**Explainer:** Inner joins return *only* matching rows (making A false). They are the most widely used join type (B), adding more joins increases processing overhead (C), and SQL imposes no theoretical limit on the number of tables you can join (D).

---

### **Question 5**

**Which of the following is true regarding Aliases? (Select all that apply.)**

* **A.** Aliases are often used to make column names more readable.
* **B.** SQL aliases are used to give a table, or a column in a table, a temporary name.
* **C.** An alias only exists for the duration of the query.

**Correct Answers:** **A, B, C** *(Select all 3)*
**Explainer:** Aliases (`AS`) assign temporary, readable names to tables or columns strictly for the execution of that single query without altering the underlying database schema.

---

### **Question 6**

**What is wrong with the following query?**

```sql
SELECT Customers.CustomerName, Orders.OrderID
FROM LEFT JOIN ON Customers.CustomerID = Orders.CustomerID FROM Orders AND Customers
ORDER BY
CustomerName;

```

* **A.** The table name comes after the join condition
* **B.** Should be using an inner join rather than a left join
* **C.** Column names do not have an alias

**Correct Answer:** **A**
**Explainer:** In valid SQL syntax, the table names must be specified *before* the `ON` join condition (e.g., `FROM Customers LEFT JOIN Orders ON Customers.CustomerID = Orders.CustomerID`).

---

### **Question 7**

**What is the difference between a left join and a right join?**

* **A.** The only difference between a left and right join is the order in which the tables are relating.
* **B.** There is actually no difference between a left and a right join.
* **C.** A right join is always used before a full outer join, whereas a left join is always used after a full outer join
* **D.** A left join always is used before a right join in a query statement

**Correct Answer:** **A**
**Explainer:** A `LEFT JOIN` keeps all rows from the first (left) table and matches from the second; a `RIGHT JOIN` does the reverse. Reversing the table order turns any `RIGHT JOIN` into an equivalent `LEFT JOIN`.

---

### **Question 8**

**If you perform a cartesian join on a table with 10 rows and a table with 20 rows, how many rows will there be in the output table?**

* **A.** 10
* **B.** 20
* **C.** 200
* **D.** 15

**Correct Answer:** **C** *(200)*
**Explainer:** A Cartesian (cross) join pairs every row in the first table with every row in the second table: $10 \times 20 = 200$ rows.

---

### **Question 9**

**Which of the following statements about Unions is true? (Select all that apply.)**

* **A.** The columns must also have similar data types
* **B.** The order of the SELECTed columns in a UNION does not matter
* **C.** The UNION operator is used to combine the result-set of two or more SELECT statements
* **D.** Each SELECT statement within UNION must have the same number of columns

**Correct Answers:** **A, C, D**
**Explainer:** `UNION` stacks result sets from two or more `SELECT` queries (C), requiring the same number of columns (D) with compatible data types (A) in the **exact same order** (making B false).

---

### **Question 10**

**Data scientists need to use joins in order to: (Select the best answer)**

* **A.** Create new tables.
* **B.** Filter data from multiple tables.
* **C.** Retrieve data from multiple tables.

**Correct Answer:** **C**
**Explainer:** The primary purpose of joins is to combine and retrieve related data spread across multiple normalized tables in a relational database.

---

### **Answer Key Summary**

| Question | Correct Option(s) | Answer Text |
| --- | --- | --- |
| **Q1** | **A** | Subqueries always process the innermost query first and work outward. |
| **Q2** | **B** | Joins are usually faster, but subqueries can be more reliable, so it depends on your situation. |
| **Q3** | *See diagram* | Check which Venn diagram circle(s) are shaded |
| **Q4** | **B, C, D** | Popular join type; performance worsens with more joins; no limit to number of tables |
| **Q5** | **A, B, C** | All 3 statements |
| **Q6** | **A** | The table name comes after the join condition |
| **Q7** | **A** | The only difference between a left and right join is the order in which the tables are relating. |
| **Q8** | **C** | 200 |
| **Q9** | **A, C, D** | Similar data types; combines two or more SELECTs; same number of columns |
| **Q10** | **C** | Retrieve data from multiple tables. |
