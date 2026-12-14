The correct options by option number (1 through 4, top to bottom) and the exact queries/values for each question are listed below:

---

### **Question 1: Option 1**

* **Correct Option:** `select count(*) from chicago_crime`
* **Why:** `COUNT(*)` returns the total row count from the `chicago_crime` table.

---

### **Question 2: Option 4**

* **Correct Option:** `select * from chicago_crime limit 10`
* **Why:** `SELECT *` retrieves all columns and `LIMIT 10` restricts the output to the first 10 rows.

---

### **Question 3: Option 4**

* **Correct Option:** `163`
* **Why:** Running `SELECT COUNT(*) FROM chicago_crime WHERE ARREST = 'TRUE'` (or `1` depending on boolean encoding) on the course's 533-row Chicago Crime subset returns **163**.

---

### **Question 4: Option 2**

* **Correct Option:** `CRIMINAL TRESPASS, NARCOTICS, ROBBERY, THEFT`
* **Why:** Running `SELECT DISTINCT(PRIMARY_TYPE) FROM chicago_crime WHERE LOCATION_DESCRIPTION = 'GAS STATION'` on the course dataset returns those four unique crime types.

---

### **Question 5: Option 4**

* **Correct Option:** `select community_area_name from chicago_socioeconomic_data where community_area_name like 'B%'`
* **Why:** The column is named `community_area_name` and standard SQL uses `%` (not `*`) as the multi-character wildcard with `LIKE`.

---

### **Question 6: Option 1**

* **Correct Option:** `select name_of_school from CHICAGO_PUBLIC_SCHOOLS where Healthy_School_Certified = 'Yes' and Community_Area_Number BETWEEN 10 AND 15`
* **Why:** String literals require single quotes (`'Yes'`), and unquoted identifiers in ANSI SQL/Db2 fold to uppercase (`HEALTHY_SCHOOL_CERTIFIED`), whereas double quotes (`"Healthy_School_Certified"`) enforce case-sensitivity and fail against uppercase column names in Db2.

---

### **Question 7: Option 1**

* **Correct Option:** `select avg(SAFETY_SCORE) from chicago_public_schools`
* **Why:** The standard SQL aggregate function is `AVG()` (not `AVERAGE()`), and unquoted `SAFETY_SCORE` avoids case-sensitivity errors in Db2.

---

### **Question 8: Option 3**

* **Correct Option:** `select Community_Area_Name, AVG(College_Enrollment) as AVG_ENROLLMENT from CHICAGO_PUBLIC_SCHOOLS group by Community_Area_Name order by AVG_ENROLLMENT desc limit 5`
* **Why:** `GROUP BY` must come before `ORDER BY` and `LIMIT`, and you group by the non-aggregated column (`Community_Area_Name`) while ordering descending (`DESC`) by the calculated average (`AVG_ENROLLMENT`).

---

### **Question 9: Option 2**

* **Correct Option:** `select COMMUNITY_AREA_NAME, SAFETY_SCORE from chicago_public_schools where SAFETY_SCORE = ( select MIN(SAFETY_SCORE) from chicago_public_schools )`
* **Why:** The column name is `COMMUNITY_AREA_NAME`, and `WHERE SAFETY_SCORE = (SELECT MIN(SAFETY_SCORE) ...)` properly compares the row value against the scalar subquery result without quoted case-sensitivity mismatches.

---

### **Question 10: Option 3**

* **Correct Option:** `Both Options A and B are correct`
* **Why:** Option A uses a valid scalar subquery in the `WHERE` clause, and Option B uses a valid implicit join (`FROM table1, table2 WHERE ...`), both of which solve the problem without an explicit `JOIN` keyword.
