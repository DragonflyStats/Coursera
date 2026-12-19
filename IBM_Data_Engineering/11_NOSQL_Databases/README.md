# Introduction to NoSQL Databases (IBM Data Engineering)

This repository documents my work, notes, and final capstone project for **Introduction to NoSQL Databases** (Course 11 of 16 in the **IBM Data Engineering Professional Certificate**, completed **November 30, 2026**).

## Course Overview

* **Provider:** IBM (via Coursera)
* **Instructor:** Rav Ahuja
* **Specialization:** IBM Data Engineering Professional Certificate (Course 11 of 16)
* **Completion Date:** November 30, 2026

## Course Modules & Graded Results

| Module | Topic | Key Concepts & Tools | Graded Score(s) |
| :--- | :--- | :--- | :--- |
| **Module 1** | Introducing NoSQL | NoSQL categories (key-value, document, column, graph), ACID vs. BASE, CAP Theorem, RDBMS vs. NoSQL, Vector Databases | Basics of NoSQL: **100%**<br>Distributed Data: **100%** |
| **Module 2** | MongoDB | Document data modeling, CRUD operations, Indexing, Aggregation Framework, Replication & Sharding, Python integration | Basics of MongoDB: **100%**<br>Getting Started: **100%** |
| **Module 3** | Apache Cassandra | Wide-column architecture, `cqlsh`, CQL data types, Keyspace & Table operations, CRUD | Cassandra Basics: **100%**<br>Working with Cassandra: **80%** |
| **Module 4** | Final Project | End-to-end data migration, querying, exporting, and indexing across MongoDB and Apache Cassandra | Final Project (AI Graded): **100%**<br>Final Quiz: **93.33%** |
| **Module 5** | IBM Cloudant *(Optional)* | Managed DBaaS (Apache CouchDB), JSON document store, Dashboard & HTTP API, Offline-First | *Optional (no graded items)* |

---

## Final Project: Data Engineering for a Consulting Firm

**Scenario:** Acting as a data engineer at a data analytics consulting firm, move data from external sources into MongoDB and Apache Cassandra, run analytical queries, export subsets of data, and create secondary indexes inside the Skills Network Cloud IDE (Theia/Docker)[cite: 3].

### Tools & Technologies
* **MongoDB** (`mongoimport`, `mongosh`, `mongoexport`)
* **Apache Cassandra** (`cqlsh`, `COPY`, secondary indexes)
* **Data Formats:** JSON (`movies.json`), CSV (`partial_data.csv`)

### Setup & Data Source
Download the sample dataset (`movies.json`, 100 movie documents):
```bash
curl -O [https://cf-courses-data.s3.us.cloud-object-storage.appdomain.cloud/IBMSkillsNetwork-DB0151EN-edX/labs/FinalProject/movies.json](https://cf-courses-data.s3.us.cloud-object-storage.appdomain.cloud/IBMSkillsNetwork-DB0151EN-edX/labs/FinalProject/movies.json)

```

---

### Exercise 1: Working with MongoDB (Tasks 1–5)

#### Task 1: Import `movies.json`

Import the dataset into the `entertainment` database and `movies` collection:

```bash
mongoimport -u root -p <PASSWORD> --authenticationDatabase admin --db entertainment --collection movies --file /home/project/movies.json

```

* **Result:** `100 document(s) imported successfully. 0 document(s) failed to import.`

#### Task 2: Year with the Most Movies Released

```javascript
use entertainment

db.movies.aggregate([
  { "$group": { "_id": "$year", "moviecount": { "$sum": 1 } } },
  { "$sort": { "moviecount": -1 } },
  { "$limit": 1 }
])

```

* **Output:** `[ { _id: 2016, moviecount: 73 } ]`

#### Task 3: Count Movies Released After 1999

```javascript
db.movies.countDocuments({ year: { $gt: 1999 } })

```

* **Output:** `99`

#### Task 4: Average Votes for Movies Released in 2007

```javascript
db.movies.aggregate([
  { $match: { year: 2007 } },
  { $group: { _id: "$year", averageVotes: { $avg: "$Votes" } } }
])

```

* **Output:** `[ { _id: 2007, averageVotes: 192.5 } ]`

#### Task 5: Export Partial Data to CSV

Export `_id`, `title`, `year`, `rating`, and `director` into `partial_data.csv`:

```bash
mongoexport -u root -p <PASSWORD> --authenticationDatabase admin \
  --db entertainment --collection movies \
  --type=csv --fields=_id,title,year,rating,director \
  --out=partial_data.csv

head -n 15 partial_data.csv

```

---

### Exercise 2: Working with Apache Cassandra (Tasks 6–10)

Connect to the Cassandra Query Language Shell (`cqlsh`):

```bash
cqlsh --username cassandra --password <PASSWORD>

```

#### Task 6: Create the `entertainment` Keyspace

```sql
CREATE KEYSPACE entertainment
WITH replication = {'class':'SimpleStrategy', 'replication_factor': 3};

DESCRIBE keyspaces;

```

#### Task 7: Create Table & Import `partial_data.csv`

```sql
USE entertainment;

CREATE TABLE movies (
  id text PRIMARY KEY,
  title text,
  year text,
  rating text,
  director text
);

COPY entertainment.movies(id, title, year, rating, director)
FROM '/home/project/partial_data.csv'
WITH DELIMITER=',' AND HEADER=TRUE;

```

* **Result:** `100 rows imported from 1 files (0 skipped).`

#### Task 8: Count Rows in `movies`

```sql
SELECT COUNT(*) FROM movies;

```

* **Output:** `100`

#### Task 9: Create & Verify Secondary Index on `rating`

```sql
CREATE INDEX IF NOT EXISTS rating_index ON entertainment.movies (rating);

DESCRIBE INDEX entertainment.rating_index;

SELECT index_name, table_name, options
FROM system_schema.indexes
WHERE keyspace_name = 'entertainment';

```

#### Task 10: Count Movies Rated `'G'`

```sql
SELECT COUNT(*) FROM movies WHERE rating = 'G';

```

* **Output:** `32`

---

## Project Deliverables

| File | Description |
| --- | --- |
| `01-mongo-import.png` | Successful `mongoimport` of 100 documents |
| `02-most-movies-year.png` | Aggregation query & output (`2016`, `73` movies) |
| `03-movies-count-1999.png` | Count of movies after 1999 (`99`) |
| `04-average-votes.png` | Average votes for 2007 (`192.5`) |
| `05-mongo-export.png` | `mongoexport` command & preview of `partial_data.csv` |
| `06-describe-keyspaces.png` | `entertainment` keyspace listed in `DESCRIBE keyspaces;` |
| `07-movies-imported.png` | `COPY` import of 100 rows into `entertainment.movies` |
| `08-movies-count.png` | Row count verification (`100`) |
| `09-movies-rating-index.png` | Creation & verification of `rating_index` |
| `10-g-rated-movies.png` | Count of `'G'`-rated movies (`32`) |

---

## Notes

* Credentials shown in lab environments are ephemeral and replaced with `<PASSWORD>` placeholders here.
* Skills Network Cloud IDE sessions are non-persistent, so databases and datasets must be re-initialized in each new session.


