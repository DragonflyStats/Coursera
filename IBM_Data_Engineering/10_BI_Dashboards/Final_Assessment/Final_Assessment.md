Here is the tidied-up and well-organized version of your coursework notes:

## Final Assignment and Final Quiz

### Progress Status

* **Videos:** All completed
* **Readings:** 4 minutes left
* **Graded Assessments:** 2 left

---

### Module Overview

In this module, you’ll complete your practice project and final course project, which bring together concepts and practices you previously learned in the first two modules. In the final project, you will design and load data into a data warehouse using facts and dimension tables. Then you’ll write aggregation queries using cube and rollup functions and create a materialized view.

Your final assignment will be reviewed and graded by your peers or through an AI-graded, auto-scored assignment. In the optional lesson, you will explore the workings of IBM Db2 data warehouse system architecture, view use cases, and understand the key capabilities and integrations available with IBM Db2 Warehouse. The hands-on labs in this lesson will enable you to gain practical knowledge on how to create a Db2 service instance, how to populate a data warehouse using IBM Db2, and how to query the data warehouse using IBM Db2.

---

### Learning Objectives & Tasks

1. Design fact and dimension tables
2. Write queries using grouping sets, rollups, and cubes
3. Create a materialized view
4. Create a Db2 instance on IBM Cloud
5. Locate and explore the Db2 console on IBM Cloud
6. Create credentials for accessing a Db2 instance on IBM Cloud
7. Design a data warehouse
8. Load data into a data warehouse
9. Write aggregation queries
10. Create a materialized view

-------------------------------------------------------------------


Here is the extracted text from the grading criteria image, formatted clearly as Markdown:

## Grading Criteria

The final assignment consists of **13 questions** worth **15 points**.

* **Question 1:** What type of schema is being designed for the data warehouse? (**1 point**)
* **Question 2:** Which fields are appropriate for the `MyDimDate` table at day-level granularity?. (**2 points**)
* **Question 3:** Which fields are appropriate for the `MyDimWaste` dimension table?. (**1 point**)
* **Question 4:** Which table contains measurable metrics like waste collected?. (**1 point**)
* **Question 5:** Which key is typically used in dimension tables to uniquely identify each record?. (**1 point**)
* **Question 6:** Which elements are typically included in the `MyFactTrips` table?. (**1 point**)
* **Question 7:** Why were the original tables (`MyDimDate`, `MyDimWaste`, `MyDimZone`, `MyFactTrips`) replaced in the project database?. (**1 point**)
* **Question 8:** Where should the CSV files be uploaded before loading into PostgreSQL?. (**1 point**)
* **Question 9:** Which tables do you need to create and load for the revised schema in the `FinalProject` database?. (**2 points**)
* **Question 10:** Which SQL feature is used to summarize data across multiple levels of aggregation?. (**1 point**)
* **Question 11:** Which SQL query type produces hierarchical totals from the most detailed level up to a grand total?. (**1 point**)
* **Question 12:** Which SQL operation calculates all possible combinations of aggregates for the selected columns?. (**1 point**)
* **Question 13:** What is the purpose of creating a materialized view?. (**1 point**)

------------------------------------------------------------------

### Extracted Text

**Question 1** | MULTIPLE CHOICE

What type of schema is being designed for the data warehouse?

*Hint: Refer to the Final Assignment: Data Warehouse Fundamentals, Exercise 1.*

* Flat file schema


* Star schema


* Galaxy schema


* Snowflake schema



---

### Answer

**Star schema**

* **Explanation:** The lab exercises design a data warehouse consisting of a central fact table (`FactTrips`) surrounded by dimension tables (`DimDate`, `DimStation`, `DimWaste`), which is the classic structure of a **star schema**.

----------------------------------------------------
**Question 2** | MULTIPLE SELECT

Which fields are appropriate for the MyDimDate table at day-level granularity? (Select 2 that apply).

*Hint: Refer to the Final Assignment: Data Warehouse Fundamentals, Exercise 1 - Task 1.*

* stationid


* total_waste


* month, weekday


* dateid, year



------------------------------------------------------------------


**Question 4** | MULTIPLE CHOICE

Which table contains measurable metrics like waste collected?

*Hint: Refer to Final Assignment: Data Warehouse Fundamentals, Exercise 1 – Task 4.*

* MyDimZone


* MyDimDate


* MyFactTrips


* MyDimWaste

The correct answer for Question 4 is **MyFactTrips**.

* **Explanation:** Fact tables (such as `FactTrips` or `MyFactTrips`) contain measurable metrics and numerical values—like `Wastecollected`—whereas dimension tables contain descriptive attributes.


-------------------------------------------------------------------------------

**Question 5** | MULTIPLE CHOICE

Which key is typically used in dimension tables to uniquely identify each record?

*Hint: Refer to the Final Assignment: Data Warehouse Fundamentals, Exercise 2 – Tasks 5–8.*

* Foreign Key


* Primary Key


* Composite Measure


* Index Key



---

### Answer

**Primary Key**

* **Explanation:** A primary key is used in dimension tables (as well as other database tables) to uniquely identify each individual record or row.


### Extracted Text

**Question 6** | MULTIPLE CHOICE

Which elements are typically included in the MyFactTrips table?

*Hint: Refer to the Final Assignment: Data Warehouse Fundamentals, Exercise 2 – Task 8.*

* Month names


* Station addresses


* Descriptive text fields


* Foreign keys to dimension tables



---

### Answer

**Foreign keys to dimension tables**

* **Explanation:** Fact tables (such as `FactTrips` or `MyFactTrips`) contain measurable metrics and foreign keys referencing primary keys in the related dimension tables (e.g., `dateid_SK`, `stationid_SK`, `truckid_SK` referencing `DimDate`, `DimStation`, and `DimWaste`), rather than descriptive text fields or attribute names.

------------------------------------------------------------------



**Question 8** | MULTIPLE CHOICE

Where should the CSV files be uploaded before loading into PostgreSQL?

*Hint: Refer to Final Assignment: Data Warehouse Fundamentals, Exercise 3 – Tasks 9–12.*

* `/usr/local/bin/`

* `/home/user/`

* `/var/lib/pgadmin/`

* `/tmp/`


---

### Answer

**/tmp/**

* **Explanation:** In the lab environment setup for PostgreSQL (such as pgAdmin), CSV files are typically uploaded to the `/tmp/` directory so they can be easily accessed and loaded into the database tables during the exercises.

### Extracted Text

**Question 9** | MULTIPLE SELECT

Which tables do you need to create and load for the revised schema in the FinalProject database? (Select 2 that apply).

*Hint: Refer to Final Assignment: Data Warehouse Fundamentals, Exercise 3.*

* MyFactTropic


* MyDimWaste


* FactTrips


* DimDate



---

### Answer

* **FactTrips**

* **DimDate**


(Note: Depending on your exact options listed in the assignment UI, look for the newly created tables that use surrogate keys, such as `FactTrips`, `DimDate`, `DimStation`, or `DimWaste` as defined in the revised schema scripts.)

-------------------------------------------------------------------------

**Question 10** | MULTIPLE CHOICE

Which SQL feature is used to summarize data across multiple levels of aggregation?

*Hint: Refer to Final Assignment: Data Warehouse Fundamentals, Exercise 4 – Task 13.*

* Grouping Sets


* Rollup


* Cube


* Materialized View

The correct answer for Question 10 is **Grouping Sets**.

* **Explanation:** The `GROUPING SETS` feature in SQL allows you to specify multiple distinct grouping clauses in a single query, making it easy to summarize data across various levels of aggregation.


------------------------------------------------------------------

**Question 11** | MULTIPLE CHOICE

Which SQL query type produces hierarchical totals from the most detailed level up to a grand total?

*Hint: Refer to Final Assignment: Data Warehouse Fundamentals, Exercise 4 – Task 14.*

* Cube


* Materialized View


* Grouping Sets


* Rollup

The correct answer for Question 11 is **Rollup**.

* **Explanation:** The `ROLLUP` operator in SQL produces hierarchical subtotals and a grand total by moving from the most detailed level up through specified groupings to the highest aggregate level.

-------------------------------------------------------------------


**Question 12** | MULTIPLE CHOICE

Which SQL operation calculates all possible combinations of aggregates for the selected columns?

*Hint: Refer to Final Assignment: Data Warehouse Fundamentals, Exercise 4 – Task 15.*

* Grouping Sets
* Cube
* Materialized View
* Rollup

The correct answer for Question 12 is **Cube**.

* **Explanation:** The `CUBE` extension in SQL generates all possible aggregation combinations (subtotals) for a specified set of grouping columns, including the grand total. In contrast, `ROLLUP` creates hierarchical aggregations based on a specific column order, and `GROUPING SETS` allows you to define exact custom groupings.

--------------------------------------------------------------------

### Extracted Text

**Question 13** | MULTIPLE CHOICE

What is the purpose of creating a materialized view?

*Hint: Refer to Final Assignment: Data Warehouse Fundamentals, Exercise 4 – Task 16.*

* To delete old data


* To define new tables


* To store precomputed query results for faster access


* To perform data loading from CSV



---

### Answer

**To store precomputed query results for faster access**

* **Explanation:** A materialized view stores the result set of a complex, resource-intensive query physically so that data can be retrieved quickly without having to recompute the query every time it is accessed.
