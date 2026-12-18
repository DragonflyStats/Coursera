Here are the answers and SQL queries for the **Module 1 Coding Questions**:

### **Question 1**

**SQL Query:**

```sql
SELECT *
FROM Employees;

```

**Answer:** **`590 Columbia Boulevard West, Lethbridge, AB, CANADA T1K 5N8`** *(Option D)*

* **Explainer:** Looking at the row for `Robert King` (`EmployeeId = 7`), his address is `590 Columbia Boulevard West`, city `Lethbridge`, state `AB`, country `Canada`, and postal code `T1K 5N8`.

---

### **Question 2**

**SQL Query:**

```sql
SELECT FirstName, LastName, BirthDate, Address, City, State
FROM Employees;

```

**Answer:** **`Steve`** *(Option C)*

* **Explainer:** In the query output, `Steve Johnson` (`EmployeeId = 5`) has a `BirthDate` of `1965-03-03 00:00:00`.

---

### **Question 3**

**SQL Query:**

```sql
SELECT *
FROM Tracks
LIMIT 20;

```

**Answer:** **`375418`**

* **Explainer:** Row 5 (`TrackId = 5`, `"Princess of the Dawn"`) shows a value of `375418` in the `Milliseconds` column.
