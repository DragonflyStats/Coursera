## Final Quiz

### Question 1

Which of the following is a total cost of ownership consideration when choosing a data warehouse?

* A. Location
* B. Data migration
* C. Ease of use
* D. Data privacy

**Answer:** B. Data migration is a key total cost of ownership consideration when choosing a data warehouse. Migrating data from existing systems to a new data warehouse involves costs and complexities that can impact the overall investment.

---

### Question 2

Which of the following are the data sources for data marts?

* A. File data storage systems
* B. Hierarchical databases
* C. Data lakes
* D. Data warehouses

**Answer:** D. Data warehouses. Data marts typically source their data from data warehouses, providing a subset of the data tailored to specific business functions or departments.

---

### Question 3

Which of the following are data warehouse systems that offer pre-integrated bundles of hardware and software providing high performance for workloads and low maintenance overhead?

* A. Amenities
* B. Instruments
* C. Apparatuses
* D. Appliances

**Answer:** D. Appliances. Data warehouse appliances are pre-integrated bundles of hardware and software that provide high performance for data warehousing workloads with low maintenance overhead.

---

### Question 4

Which of the following statements is true regarding data lakes?

* A. It is a repository that can store a large amount of structured, semi-structured, and unstructured data in its native format.
* B. It is a system that aggregates data from one or more sources into a single, central, consistent data store to support various data analytics requirements.
* C. It is built to specifically serve a particular business function, purpose, or community of users.
* D. It is a place where data can be off-loaded without governance.

**Answer:** A. It is a repository that can store a large amount of structured, semi-structured, and unstructured data in its native format. Data lakes are designed to handle vast amounts of diverse data types, making them a flexible and scalable solution for data storage and analytics.

---

### Question 5

Which of the following is an example of a “fact” in the context of data warehousing?

* A. Order ID
* B. Make of a car
* C. Daily sales total
* D. Zip code

**Answer:** C. Daily sales total. In data warehousing, a "fact" represents a measurable event or quantity, such as sales totals, which can be analyzed and aggregated for reporting purposes.

#### Why are the other options not considered facts?

* **Order ID:** This is an identifier, not a measurable quantity. It's used to uniquely identify an order.
* **Make of a car:** This is an attribute or dimension, describing a characteristic of an entity (in this case, a car).
* **Zip code:** This is also an attribute, used to describe a location or address.

In the context of data warehousing, facts are typically numerical measures that can be aggregated, such as daily sales totals. The other options are dimensions or attributes that provide context to those facts.

---

### Question 6

Which of the following is true regarding a star schema?

* A. They are normalized snowflake schemas.
* B. They contain at most one dimension table.
* C. They can be represented by nodes on a graph.
* D. They contain at most one fact table.

**Answer:** D. They contain at most one fact table.

#### Explanation

* **A** is incorrect because star schemas are denormalized, not normalized like snowflake schemas.
* **B** is incorrect because star schemas can contain multiple dimension tables.
* **C** is incorrect because while star schemas can be represented in diagrams, calling them nodes on a graph is misleading.
* **D** is correct: a star schema typically has one central fact table surrounded by dimension tables.

---

### Question 7

What operations easily generate fact summaries that may be required by management?

* A. Staging tables
* B. Filters
* C. CUBE and ROLLUP
* D. ELT

**Answer:** C. CUBE and ROLLUP. These operations are used in SQL to generate summary reports, creating aggregate data that can be easily analyzed and presented to management.

---

### Question 8

Which of the following is one of the ways staging areas can be implemented?

* A. A set of self-contained database instances using Python
* B. A set of SQL tables in a relational database
* C. A set of SQL tables using Cognos
* D. A set of flat files in a relational database

**Answer:** B. A set of SQL tables in a relational database. This approach allows for efficient handling, transformation, and preparation of data before it's loaded into the data warehouse.

---

### Question 9

Which of the following statements accurately describes the differences between star and snowflake schemas in data modeling?

* A. Star schemas are based on denormalized data, whereas snowflake schemas are based on normalized data.
* B. Star schemas consist of multiple levels of hierarchies for dimension tables, while snowflake schemas do not.
* C. Star schemas do not use foreign keys, whereas snowflake schemas rely heavily on foreign keys.
* D. Snowflake schemas are typically used for smaller datasets, whereas star schemas are used for larger datasets.

**Answer:** A. Star schemas are based on denormalized data, whereas snowflake schemas are based on normalized data.

#### Explanation

* **Star schemas** have denormalized data, meaning dimension tables are not broken down into smaller tables. This simplifies querying and often improves performance.
* **Snowflake schemas**, on the other hand, have normalized data, meaning dimension tables are decomposed into multiple related tables. This reduces data redundancy and can save storage space, but often at the cost of more complex queries.

---

### Question 10

What is the main difference between fact tables and dimension tables in the context of populating a data warehouse?

* A. Fact tables are static and rarely change, while dimension tables are dynamic and frequently updated.
* B. Fact tables store descriptive information about business entities, while dimension tables store numerical data.
* C. Fact tables are dynamic and require frequent updating, while dimension tables are more static and don't change often.
* D. Fact tables contain only primary keys, while dimension tables contain only foreign keys.

**Answer:** C. Fact tables are dynamic and require frequent updating, while dimension tables are more static and don't change often.

* **Fact tables:** Store quantitative data for analysis and are updated frequently to reflect new transactions or events.
* **Dimension tables:** Contain descriptive attributes related to the facts and are typically more static, providing context for the facts.

---

### Question 11

Which of the following are the key components of a general data warehousing architecture?

* A. Firewall
* B. Data sources
* C. ETL layer
* D. Data repository

**Answer:** The key components are **B. Data sources**, **C. ETL layer**, and **D. Data repository**.

These elements are crucial in the process of extracting, transforming, and loading (ETL) data into the data warehouse, where it can be stored and analyzed effectively.

---

### Question 12

Which of the following are NOT typical functions of a staging area? (Select two)

* A. Running transactional operations
* B. Storing long-term historical data
* C. Data integration
* D. Data normalization

**Answer:** **A. Running transactional operations** and **B. Storing long-term historical data** are NOT typical functions of a staging area.

* **Running transactional operations** is typically handled by OLTP (Online Transaction Processing) systems.
* **Storing long-term historical data** is usually the role of the data warehouse or data lakes.
* The staging area primarily deals with data integration and data normalization to prepare data for loading into the data warehouse.
