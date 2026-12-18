Here are the answers and brief explanations for the **Module 1 Quiz** questions. *(Note: Questions 6 and 7 reference ER diagram images that were not included in the text you pasted—if you upload or describe those diagrams, I can confirm them for you.)*

---

### **Question 1**

**Select the jobs below that may use SQL in their work. (Select all that apply.)**

* **Correct Answers:** **QA Engineer**, **Data Scientist**, **Data Analyst**, **DBA**, **Backend Developer** *(Select all 5)*
* **Explanation:** All of these roles interact with relational databases—whether for querying/testing data (QA Engineer), modeling and analysis (Data Scientist, Data Analyst), database administration (DBA), or building server-side logic (Backend Developer).

---

### **Question 2**

**How does a data scientist and DBA differ in how they use SQL?**

* **Correct Answer:** **DBAs manage the database for other users.**
* **Explanation:** Database Administrators (DBAs) focus on database maintenance, security, backups, access control, and performance for all users, whereas data scientists primarily query, extract, and manipulate data for analysis and modeling.

---

### **Question 3**

**Which of the following statements are true of Entity Relationship (ER) Diagrams? (Select all that apply.)**

* **Correct Answers:**
* **They usually are represented in a visual format.**
* **They are usually a representation of a business process.**
* **They identify the Primary Keys**
* **They show you the relationships between tables.**


* **Explanation:** ER diagrams visually map out entities, attributes, primary/foreign keys, and relationships reflecting business processes. They do not speed up query execution time, and they represent attributes, keys, and relationships in addition to entities.

---

### **Question 4**

**Select the query below that will retrieve all columns from the customers table.**

* **Correct Answer:** **`SELECT * FROM customers`**
* **Explanation:** The asterisk (`*`) is the SQL wildcard used to select every column from a table. (The first option lists specific columns manually, and `RETRIEVE` / `(*)` are invalid syntax.)

---

### **Question 5**

**Select the query that will retrieve only the Customer First Name, Last Name, and Company.**

* **Correct Answer:**
```sql
SELECT 
FirstName
,LastName
,Company
FROM customers

```


* **Explanation:** Column names in a `SELECT` clause must be separated by commas. The other specific-column queries are missing commas between column names.

---

### **Question 6**

**The ER diagram below is depicting what kind of relationship between the EMPLOYEES and CUSTOMERS tables?**

* **Status:** *Image missing from prompt.*
* **How to tell on the diagram:** Look at the crow's foot notation at each end of the connecting line between `EMPLOYEES` and `CUSTOMERS`:
* **One-to-many** (`1` on `EMPLOYEES`, crow's foot on `CUSTOMERS`) — *Note: In the standard UC Davis Chinook sample database used in this course, `EMPLOYEES` (`EmployeeId`) to `CUSTOMERS` (`SupportRepId`) is a **One-to-many** relationship, as one employee supports many customers.*



---

### **Question 7**

**The data model depicted in the ER diagram below could be described as a _______________.**

* **Status:** *Image missing from prompt.*
* **How to tell on the diagram:**
* **Relational Model** — tables are normalized and linked together via primary/foreign keys across many entities (like the Chinook schema used in this course).
* **Star Schema** — one central fact table directly surrounded by dimension tables.
* **Transactional Model** — optimized for high-volume OLTP inserts/updates.



---

### **Question 8**

**When using the "CREATE TABLE" command and creating new columns for that table, which of the following statements is true?**

* **Correct Answer:** **You must assign a data type to each column**
* **Explanation:** Every column defined in a `CREATE TABLE` statement requires a name and a data type (e.g., `INT`, `VARCHAR`, `DATE`). You do not need to insert data when creating the table.

---

### **Question 9**

**Look at the values in the two columns below. Based on the values in each column, which column could potentially be used as a primary key?**

* **Correct Answer:** **Column 1**
* **Explanation:** A primary key must contain **unique** values with no duplicates. Column 1 has all unique values (`5, 6, 1, 2, 34, 8, 9`), while Column 2 contains duplicates (`4` appears twice and `5` appears twice).

---

### **Question 10**

**In order to retrieve data from a table with SQL, every SQL statement must contain?**

* **Correct Answer:** **`SELECT`**
* **Explanation:** The `SELECT` clause is mandatory for every data retrieval query in SQL.

---

### **Quick Answer Key Summary**

| Question | Correct Answer |
| --- | --- |
| **Q1** | All 5 (`QA Engineer`, `Data Scientist`, `Data Analyst`, `DBA`, `Backend Developer`) |
| **Q2** | `DBAs manage the database for other users.` |
| **Q3** | Visual format, Representation of a business process, Identify Primary Keys, Show relationships between tables |
| **Q4** | `SELECT * FROM customers` |
| **Q5** | `SELECT FirstName ,LastName ,Company FROM customers` |
| **Q6** | *Diagram needed* (likely `One-to-many` in the Chinook schema) |
| **Q7** | *Diagram needed* (likely `Relational Model`) |
| **Q8** | `You must assign a data type to each column` |
| **Q9** | `Column 1` |
| **Q10** | `SELECT` |
