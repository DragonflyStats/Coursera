## **Module 4: Final Project: Working with NoSQL Databases** 

### Overview

Module 4 is the hands-on capstone for the course, placing you in the role of a data engineer at a consulting firm tasked with importing, querying, and migrating data between **MongoDB** and **Apache Cassandra** inside the Skills Network Cloud IDE (Theia/Docker).

### Key Components & Graded Assessments

* **Setup & Practice Lab:** *Lab: Setup and Practice Assignment* (importing/exporting data across MongoDB and Cassandra, and creating Cassandra indexes).


* **Final Assignment: Data Engineering for a Consulting Firm** (10 tasks total):
* **Exercise 1 — Working with MongoDB (Tasks 1–5):**
1. **Import JSON Data:** Load `movies.json` into the `entertainment` database under the `movies` collection (100 documents imported).


2. **Most Released Year:** Aggregate to find the year with the most movies released (`2016`, with `73` movies).


3. **Count After 1999:** Count movies released after 1999 (`99` movies).


4. **Average Votes for 2007:** Aggregate average votes for 2007 releases (`192.5`).


5. **Export to CSV:** Export `_id`, `title`, `year`, `rating`, and `director` into `partial_data.csv`.

--------------------------------------------


* **Exercise 2 — Working with Apache Cassandra (Tasks 6–10):**
6. **Create Keyspace:** Create the `entertainment` keyspace and verify with `DESCRIBE keyspaces`.
7. **Import CSV Data:** Create the `movies` table (all columns as `text`) and import `partial_data.csv` via `COPY` (100 rows).
8. **Count Rows:** Run `SELECT COUNT(*) FROM movies;` (`100` rows).
9. **Create Secondary Index:** Create `rating_index` on the `rating` column and verify via `DESCRIBE movies;`.
10. **Query by Rating:** Count movies rated `'G'` (`32` movies).

--------------------------------------------


* **Your Graded Results:**
* **Option 1: AI Graded - Final Project: Submission and Evaluation:** **100%** *(Option 2: Peer Graded shows as overdue, which you can ignore since Option 1 is already passed).*
* **Final Quiz:** **93.33%**



Would you like a summary of **Module 5 ([Optional] Introducing IBM Cloudant)** to round out the series?
