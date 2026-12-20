**Module 3: Final Assignment and Final Quiz** is the capstone of the *Data Warehouse Fundamentals* course, bringing together everything covered in Modules 1 and 2 into a practical, end-to-end data warehousing project. Instead of introducing brand-new foundational theory, this module focuses on applying dimensional modeling, staging, PostgreSQL loading, advanced SQL aggregations, and materialized views—alongside an optional track using **IBM Db2 Warehouse** on IBM Cloud.

---

### 1. Module Overview & Learning Objectives

The core tasks and objectives you complete in Module 3 include:

* Designing fact and dimension tables for a star schema
* Setting up, revising, and loading data into a data warehouse database (`FinalProject`)
* Writing multi-dimensional aggregation queries using `GROUPING SETS`, `ROLLUP`, and `CUBE`
* Creating a materialized view to store precomputed query results for faster access
* *(Optional IBM Cloud Track)* Creating a Db2 service instance, exploring the Db2 console, generating service credentials, populating and querying a Db2 data warehouse, and visualizing data with Cognos Analytics



---

### 2. The Final Project: Waste Management Data Warehouse

The capstone assignment uses a **Star Schema**—a single central fact table surrounded by dimension tables—to model operational waste collection data. In the lab workflow, the project evolves from an initial schema (`MyDimDate`, `MyDimWaste`, `MyDimZone`, `MyFactTrips`) into a revised schema in the `FinalProject` database because the original data format changed due to operational issues.

#### Revised Schema & Surrogate Keys

To isolate the warehouse from operational key changes, the revised tables introduce auto-incrementing **surrogate keys (`_SK`)** as primary keys in the dimensions and foreign keys in the fact table:

* **`DimDate` (Day-level granularity):** Tracks calendar and time attributes including `dateid_SK` (PK), `dateid`, `year`, `quarter`, `quarter_name`, `month`, `monthname`, `day`, `week`, `weekday`, and `weekdayname`.


* **`DimStation`:** Stores collection station attributes including `stationid_SK` (PK), `stationid`, and `city`.


* **`DimWaste`:** Tracks waste/truck attributes including `truckid_SK` (PK), `truckid`, and `TruckType`.


* **`FactTrips`:** The central fact table storing the measurable metric (`Wastecollected`) alongside `Tripid_SK` (PK), `tripid`, and foreign keys `dateid_SK`, `stationid_SK`, and `truckid_SK` referencing the three dimension tables.



#### Data Loading Workflow

When importing source CSV files into PostgreSQL through pgAdmin, files must be uploaded to the container’s `/var/lib/pgadmin/` directory rather than temporary folders like `/tmp/`, which are not permitted for that task.

---

### 3. Analytical SQL Queries & Performance Optimization

A major portion of the final assignment tests your ability to turn raw trip records into management summaries using OLAP SQL features:

* **`GROUPING SETS`:** Summarizes data across multiple distinct, custom-defined levels of aggregation in a single query.


* **`ROLLUP`:** Produces hierarchical subtotals from the most detailed grouping level all the way up to a grand total.


* **`CUBE`:** Calculates all possible combinations of aggregates for the selected grouping columns.


* **Materialized Views:** Physically stores the precomputed result set of a complex, resource-intensive query on disk so reports can be accessed quickly without recomputing aggregations every time.



---

### 4. Course Content & Optional IBM Db2 Lesson

Module 3 is organized into two tracks:

* **Core Project & Wrap-Up:**
* Practice Project Overview and Practice Project: *Introduction to Data Warehousing*
* Final Project Overview, *Identify Requirements for your Analytics System*, Final Assignment: *Data Warehouse Fundamentals*, and *Final Project Submission Guidelines and Deliverables*
* Graded Assessment options: **Option 1: AI-Graded Final Submission** (13 questions worth 15 points—where you scored **93.33%**) and **Option 2: Peer-Graded Assignment & Peer Review**
* Wrap-up readings/videos: *What's Next: Explore watsonx.data*, Course Wrap-Up, Congrats & Next Steps, and Team & Acknowledgements


* **Optional IBM Db2 Warehouse Lesson:**
* Exploring IBM Db2 data warehouse architecture, use cases, and integrations
* Activating an IBM Cloud trial account with a feature code
* Hands-on labs for creating a Db2 service instance, generating service credentials, populating the warehouse, querying with cubes/rollups/grouping sets/materialized views, analyzing Db2 data with Cognos Analytics, and completing the final assignment in IBM Db2





---

### 5. Final Assignment Key Concepts at a Glance

| Final Assignment Topic | Key Takeaway |
| --- | --- |
| **Schema Type** | **Star schema** (central fact table surrounded by dimension tables) |
| **Dimension Primary Key** | **Primary key** (using surrogate keys `_SK` in the revised schema) |
| **Fact Table Contents** | Measurable metrics (e.g., `Wastecollected`) + **foreign keys** to dimension tables |
| **CSV Upload Path** | `/var/lib/pgadmin/` (not `/tmp/`) |
| **Why Tables Were Replaced** | Operational data format changes / transition to the revised schema (`DimDate`, `DimStation`, `DimWaste`, `FactTrips`) |
| **`GROUPING SETS` / `ROLLUP` / `CUBE`** | Multiple custom aggregations / hierarchical totals / all possible combinations |
| **Materialized View Purpose** | Store precomputed query results for faster analytical access

 |
