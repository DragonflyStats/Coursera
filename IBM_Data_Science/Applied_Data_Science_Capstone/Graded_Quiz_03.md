## Graded Quiz 03 - **EDA with SQL**:

* **Question 1:** **`SELECT * from SPACEXTBL LIMIT 20`**
* In SQLite/Db2/MySQL, `LIMIT 20` restricts the query output to the first 20 rows (`SELECT TOP` is T-SQL/SQL Server syntax, and `where count(*)=20` / `MAX 20` are invalid syntax).


* **Question 2:** **`select min(payload_mass__kg_) from SPACEXTBL`**
* `MIN(payload_mass__kg_)` directly aggregates and returns the minimum payload mass in the table (whereas `ORDER BY ... DESC LIMIT 1` and `MAX(...)` return the maximum payload mass).


* **Question 3:** **`SELECT sum(PAYLOAD_MASS__KG_) as Total_Payload_Mass from SPACEXTBL`**
* `SUM()` computes the total mass across rows, and `AS Total_Payload_Mass` assigns the exact requested column alias (`COUNT()` only counts rows).


* **Question 4:** **`select count("Mission_Outcome") as MISSION_OUTCOME_COUNT,Launch_Site from SPACEXTBL group by "Launch_Site";`**
* `COUNT()` tallies the mission outcome records per group (`SUM()` fails on text strings like `'Success'`).


* **Question 5:** **`CCAFS LC-40,KSC LC-39A, VAFB SLC-4E , CCAFS SLC-40`**
* Those are the exact four distinct launch site codes present in `SPACEXTBL` (`SELECT DISTINCT Launch_Site FROM SPACEXTBL`).
