The answers and explanations for the 10 questions from the **Graded Quiz: Advanced SQL for Data Engineers** are listed below:

---

### **Question 1**

**Correct Answers (Choose Two):**

* **`FROM chicago_socioeconomic_data a LEFT JOIN chicago_public_schools b ON a.community_area_number = b.community_area_number`**
* **`FROM chicago_public_schools a RIGHT JOIN chicago_socioeconomic_data b ON a.community_area_number = b.community_area_number`**

**Why:** Both statements return all rows from `chicago_socioeconomic_data` (where the hardship index is stored) matched with `chicago_public_schools` using proper table aliases (`a` and `b`) to avoid ambiguous column errors.

---

### **Question 2**

**Correct Answer:**

* **`12`**

**Why:** In the IBM Chicago Crime dataset used in the course lab, filtering for crimes with a `LOCATION_DESCRIPTION` matching schools (such as `SCHOOL, PUBLIC, BUILDING`, `SCHOOL, PUBLIC, GROUNDS`, `SCHOOL, PRIVATE, BUILDING`, etc.) returns **12** rows.

---

### **Question 3**

**Correct Answer:**

* **`CREATE VIEW SCHOOL_DATA AS SELECT NAME_OF_SCHOOL AS School_Name, Safety_Icon AS Safety_Rating, Family_Involvement_Icon AS Family_Rating, Environment_Icon AS Environment_Rating, Instruction_Icon AS Instruction_Rating, Leaders_Icon AS Leaders_Rating, Teachers_Icon AS Teachers_Rating FROM chicago_public_schools;`**

**Why:** Creating a view requires the `CREATE VIEW <view_name> AS SELECT ... FROM <table_name>;` syntax, using `AS` to alias each column.

---

### **Question 4**

**Correct Answer:**

* **`SELECT School_Name, Leaders_Rating FROM SCHOOL_DATA;`**

**Why:** Once the view `SCHOOL_DATA` is created with the aliased column names (`School_Name` and `Leaders_Rating`), you query the view directly using those new column names.

---

### **Question 5**

**Correct Answer:**

* **`All of them are required.`**

**Why:** Defining a stored procedure in Db2/MySQL requires specifying input parameter data types, wrapping the body in `BEGIN` and `END`, and temporarily changing the statement delimiter (e.g., `DELIMITER //` or `@`) so internal semicolons do not terminate the procedure creation prematurely.

---

### **Question 6**

**Correct Answer:**

* **`UPDATE CHICAGO_PUBLIC_SCHOOLS SET "Leaders_Score" = in_Leader_Score WHERE "School_ID" = in_School_ID;`**

**Why:** Modifying existing record values requires the `UPDATE ... SET <column> = <value> WHERE <condition>` statement (`ALTER` is for modifying table structure, not row data).

---

### **Question 7**

**Correct Answer:**

* **`ELSEIF in_Leader_Score < 40 THEN UPDATE CHICAGO_PUBLIC_SCHOOLS SET "Leaders_Icon" = 'Weak';`**

**Why:** In the lab's scoring rubric:

* 0–19 = `Very Weak` (the first option incorrectly checks `> 10 AND < 20`)
* 20–39 = `Weak` (`< 40` after checking `< 20`)
* 40–59 = `Average` (the third option incorrectly uses `< 80`)
* 60–79 = `Strong` (the fourth option incorrectly uses `< 60`)

---

### **Question 8**

**Correct Answer:**

* **`CALL UPDATE_LEADERS_SCORE(610281, 50)`**

**Why:** Standard SQL and IBM Db2 use the `CALL` keyword followed by the procedure name and arguments in parentheses to invoke a stored procedure.

---

### **Question 9**

**Correct Answer:**

* **`A generic ELSE clause is added with the statement “ROLLBACK WORK” to the IF ELSE structure.`**

**Why:** In IBM Db2 SQL PL (and the course lab instructions), `ROLLBACK WORK;` is the explicit transaction control statement used inside the `ELSE` block to undo uncommitted changes when an invalid score is passed.

---

### **Question 10**

**Correct Answer:**

* **`Add the statement “COMMIT WORK” after the IF ELSE statement structure.`**

**Why:** After the `IF ... END IF;` block finishes updating the table (or rolling back invalid input), `COMMIT WORK;` is placed at the end of the procedure before `END` to permanently save the transaction.
