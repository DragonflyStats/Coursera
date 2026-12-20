## **Module 4: Final Project and Assessment**

---

### Module 4 Overview: Final Project and Assessment

Module 4 brings together every concept from the course—data modeling, Entity-Relationship Diagrams (ERDs), normalization, DDL/DML scripting, views, materialized views, and cross-platform data loading—into a real-world capstone scenario. Learners design, normalize, and implement a relational database for a **coffee shop business** from scratch, moving from raw unnormalized operational data through ERD creation, **PostgreSQL** deployment via **pgAdmin**, reporting view design, and data transfer into **MySQL** via **phpMyAdmin**.

---

### 1. Approach to Database Design & Normalization

The module begins by establishing best practices for designing a scalable, analytics-ready RDBMS schema:

* **Identifying Core Entities:** Analyzing business requirements to separate real-world objects into distinct entities. In the coffee shop domain, the five foundational entities are:
* `staff`
* `sales_outlet`
* `sales_transaction`
* `customer`
* `product`


* **Resolving Many-to-Many Relationships (Normalization):** In raw transactional data, individual product line items (`product_id`, `quantity`, `price`) are often mixed together with header-level receipt details. To achieve **1NF/2NF normalization** and eliminate redundancy, a dedicated **`sales_detail`** table is introduced:
* **`sales_transaction` (Header Table):** Stores transaction-level metadata (`transaction_id` as Primary Key, `transaction_date`, `transaction_time`, plus foreign keys `sales_outlet_id`, `staff_id`, and `customer_id`).
* **`sales_detail` (Line-Item Table):** Separates individual item purchases per transaction, resolving the many-to-many relationship between transactions and products.


* **Best Practices of RDBMS Design:** Ensuring every table has a clear primary key, enforcing referential integrity via foreign keys, eliminating repeating groups, and separating transactional tables from lookup/dimension tables (such as `product_type`).



---

### 2. Building the ERD & Generating DDL in PostgreSQL

The hands-on core of Module 4 uses **pgAdmin**'s visual **ERD Tool** to translate conceptual designs directly into a live database:

* **Creating Relationships:** Placing all entities on the ERD canvas and connecting them with explicit **one-to-many (1:M) foreign key relationship lines**:
* `sales_transaction` $\leftrightarrow$ `sales_detail` (on `transaction_id`)
* `product` $\leftrightarrow$ `sales_detail` (on `product_id`)
* `product_type` $\leftrightarrow$ `product` (on `product_type_id`)
* `sales_outlet` $\leftrightarrow$ `sales_transaction` (on `sales_outlet_id`)
* `staff` $\leftrightarrow$ `sales_transaction` (on `staff_id`)
* `customer` $\leftrightarrow$ `sales_transaction` (on `customer_id`)


* **Generating & Executing SQL Scripts:** Exporting the auto-generated DDL script (`GeneratedScript.sql`) from the ERD Tool and running it inside the pgAdmin **Query Tool** connected to the target database (e.g., `COFFEE`). The script includes conditional cleanup statements (`DROP TABLE IF EXISTS public.<table_name> CASCADE;`) followed by `CREATE TABLE` definitions.
* **Verifying the Schema:** Refreshing the left-hand **Object Explorer** tree (`Servers` $\rightarrow$ `PostgreSQL` $\rightarrow$ `Databases` $\rightarrow$ `COFFEE` $\rightarrow$ `Schemas` $\rightarrow$ `public` $\rightarrow$ `Tables`) to confirm all 7 tables (`customer`, `product`, `product_type`, `sales_detail`, `sales_outlet`, `sales_transaction`, `staff`) are created.



---

### 3. Querying Data, Views, and Materialized Views

Once the database is populated, learners practice retrieving subsets of data and creating abstraction layers for reporting:

* **Sampling Data in PostgreSQL:** Using PostgreSQL's `LIMIT` syntax (e.g., `SELECT * FROM sales_detail LIMIT 100;`) to inspect large tables quickly without returning the entire dataset.
* **Standard Views (`staff_locations_view`):** Creating a virtual view that joins `staff` and `sales_outlet` to expose only `staff_id`, `first_name`, `last_name`, and `location`. It intentionally excludes administrative columns (such as `position` and `start_date`) and filters out corporate executives (`CEO`, `CFO`) based at Headquarters (`HQ`), demonstrating how views simplify multi-table joins and protect sensitive or irrelevant data without duplicating storage.
* **Materialized Views (`product_info_m_view`):** Creating a **materialized view** that joins `product` and `product_type` and **physically caches** the result set on disk for faster read performance. Unlike standard views, materialized views do not auto-update when base tables change—they must be refreshed manually via `REFRESH MATERIALIZED VIEW product_info_m_view;`. Because they behave like physical tables, their contents can also be exported directly to a CSV file.



---

### 4. Cross-Platform Data Transfer (PostgreSQL $\rightarrow$ MySQL)

The final technical stage demonstrates moving curated analytical datasets between different RDBMS platforms:

* **Exporting from PostgreSQL:** Exporting the joined data from `product_info_m_view` into a flat CSV file (`product_info_m-view.csv`).
* **Importing into MySQL via phpMyAdmin:**
1. Creating and selecting the target database (`coffee_shop_products`) in **phpMyAdmin**.
2. Navigating to the **Import** tab.
3. Uploading `product_info_m-view.csv`, selecting the **CSV** format, matching column delimiter settings, and executing the import to create and populate the destination table.





---

### Coursework & Assessments in Module 4

* **Readings & Design Guides:**
* Approach to Database Design (Including ERD)
* Best Practices of RDBMS Design
* Project Overview & Final Submission Guidelines


* **Hands-on Labs:**
* Database Design Using ERDs
* Final Project: Database Design and Implementation (using **PostgreSQL**, **MySQL**, and optionally **Db2**)


* **Graded Assessments:**
* *Option 1: AI Graded – Final Project: Submission and Evaluation* (already graded at **80%**)
* *AI Graded – Final Project Submission and Evaluation* (currently marked **Overdue**)
* *Final Exam*
