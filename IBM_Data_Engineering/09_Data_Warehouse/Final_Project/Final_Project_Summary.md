The **Data Warehouse Fundamentals Final Project** evaluates end-to-end data warehousing skills in PostgreSQL across **13 questions worth 15 points**. The assignment centers on designing a **star schema** for waste collection data, transitioning from an initial table design to a revised schema with surrogate keys in the `FinalProject` database, loading CSV data via pgAdmin, and writing OLAP aggregation queries and materialized views.

### 1. Schema Design & Table Structure

The project models a classic **star schema** consisting of a central fact table surrounded by descriptive dimension tables. Early exercises define initial tables (`MyDimDate`, `MyDimWaste`, `MyDimZone`, and `MyFactTrips`), which are later replaced in the `FinalProject` database by a revised schema (`DimDate`, `DimStation`, `DimWaste`, and `FactTrips`) that uses auto-incrementing surrogate keys (`_SK`) as primary and foreign keys.

* **`DimDate` (Day-level granularity):** Stores calendar and time attributes including `dateid_SK` (Primary Key), `dateid`, `year`, `quarter`, `quarter_name`, `month`, `monthname`, `day`, `week`, `weekday`, and `weekdayname`.


* **`DimStation`:** Captures collection station attributes including `stationid_SK` (Primary Key), `stationid`, and `city`.
* **`DimWaste`:** Stores waste and truck attributes including `truckid_SK` (Primary Key), `truckid`, and `TruckType` (whereas the initial `MyDimWaste` concept uses `wasteid` and `wastetype`).
* **`FactTrips`:** Serves as the central fact table containing the measurable metric `Wastecollected`, `Tripid_SK` (Primary Key), `tripid`, and foreign keys (`dateid_SK`, `stationid_SK`, `truckid_SK`) referencing the primary keys of the three dimension tables.



### 2. Data Loading Workflow

When importing source CSV files into PostgreSQL using pgAdmin, files cannot be loaded from temporary directories like `/tmp/`. Instead, CSV files must be uploaded to the container's pgAdmin directory at **`/var/lib/pgadmin/`** before loading into the database tables.

### 3. Analytical SQL Queries & Materialized Views

To generate management summaries from the warehouse data, the final project focuses on four SQL features:

* **`GROUPING SETS`:** Summarizes data across multiple distinct, custom-defined levels of aggregation in a single query.
* **`ROLLUP`:** Produces hierarchical totals and subtotals from the most detailed level up to a grand total.
* **`CUBE`:** Calculates all possible combinations of aggregates for the selected grouping columns.
* **Materialized Views:** Physically stores precomputed query results for faster access without recomputing complex aggregations every time the query is run.



### 4. Assessment Question Breakdown

| Questions | Points | Focus Area |
| --- | --- | --- |
| **Q1 – Q6** | 7 pts | Star schema design, dimension fields (`MyDimDate`, `MyDimWaste`), primary keys, and `MyFactTrips` metrics/foreign keys |
| **Q7 – Q9** | 4 pts | Schema revision rationale, CSV upload path (`/var/lib/pgadmin/`), and revised `FinalProject` tables (`FactTrips`, `DimDate`, etc.) |
| **Q10 – Q13** | 4 pts | SQL aggregation features (`GROUPING SETS`, `ROLLUP`, `CUBE`) and materialized views

 |
