This chat covers the completion, review, and troubleshooting of a 10-task NoSQL database final assignment involving **MongoDB** (Tasks 1–5) and **Apache Cassandra** (Tasks 6–10), with a focus on meeting automated AI-grading criteria.

### **1. Exercise 1: MongoDB (Tasks 1–5)**

* **Data Import & Querying (Tasks 1–4):** You imported `movies.json` (100 records) into the `entertainment` database and `movies` collection, and executed queries identifying the peak release year (`2016` with `73` movies), movies released after 1999 (`99`), and average votes for 2007 releases (`192.5`).


* **CSV Export Update (Task 5):** Your initial screenshot only showed the `mongoexport` command and record count. After you ran `head -n 15 partial_data.csv` to display the exported fields (`_id,title,year,rating,director`) in the same frame, Task 5 was approved.


* **Question 4 Grading Fix:** The AI grader initially awarded 1/2 points because only the aggregation query was submitted in the text box. Adding the output (`[ { _id: 2007, averageVotes: 192.5 } ]`) beneath the query resolved the deduction for full credit.



### **2. Exercise 2: Apache Cassandra (Tasks 6–10)**

* **Setup & Querying (Tasks 6–8 & 10):** After starting Cassandra and connecting to `cqlsh`, you created the `entertainment` keyspace, created the `movies` table, imported `partial_data.csv` (100 rows), verified the total row count (`100`), and queried the count of `'G'`-rated movies (`32`).


* **Troubleshooting & Resolving Task 9:**
* *Initial Attempts (2/5 and 3/5 points):* Your first screenshot cut off the bottom of `DESCRIBE movies;`, and subsequent full-frame screenshots (`Task_9_NOSQL_2.png` and `Task_9_NOSQL_3.png`) still received partial credit (3/5) because the AI vision grader had trouble distinguishing the `CREATE INDEX` confirmation line from the surrounding table properties and cached filenames.


* *Final Fix (5/5 points):* You redid Task 9 using `DESCRIBE INDEX entertainment.rating_index;` alongside a metadata query against `system_schema.indexes`, producing a clean, unambiguous table confirming `rating_index` on `movies` targeting `{'target': 'rating'}`.



### **3. Final Submission Readiness**

All 10 deliverables (`01-mongo-import.png` through `10-g-rated-movies.png`) and corresponding query/output text responses were verified and finalized for full marks.
