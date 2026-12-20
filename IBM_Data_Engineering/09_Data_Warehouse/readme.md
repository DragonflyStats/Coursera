# Data Warehouse Fundamentals — IBM Data Engineering Professional Certificate

[![Course](https://img.shields.io/badge/IBM-Data%20Warehouse%20Fundamentals-blue)](https://www.coursera.org/)
[![Database](https://img.shields.io/badge/Database-PostgreSQL%20%7C%20IBM%20Db2-336791)](https://www.postgresql.org/)
[![Schema](https://img.shields.io/badge/Modeling-Star%20%26%20Snowflake%20Schema-success)]()
[![Status](https://img.shields.io/badge/Status-Completed-brightgreen)]()

A comprehensive repository documenting coursework, SQL schemas, ETL staging workflows, aggregation queries, and the final capstone project for **Course 9 of 16: Data Warehouse Fundamentals** (part of the *IBM Data Engineering Professional Certificate*, taught by Rav Ahuja).

---

## Table of Contents

- [Project Overview](#project-overview)
- [Course Structure & Key Concepts](#course-structure--key-concepts)
  - [Module 1: Data Warehouses, Data Marts, and Data Lakes](#module-1-data-warehouses-data-marts-and-data-lakes)
  - [Module 2: Designing, Modeling, and Implementing Data Warehouses](#module-2-designing-modeling-and-implementing-data-warehouses)
  - [Module 3: Final Assignment & IBM Db2 Labs](#module-3-final-assignment--ibm-db2-labs)
- [Final Project Scenario](#final-project-scenario)
- [Data Warehouse Architecture & Star Schema](#data-warehouse-architecture--star-schema)
  - [Schema Evolution (Initial vs. Revised)](#schema-evolution-initial-vs-revised)
  - [Table Definitions (DDL)](#table-definitions-ddl)
- [Data Loading & Staging Workflow](#data-loading--staging-workflow)
- [Analytical Queries (SQL)](#analytical-queries-sql)
  - [Grouping Sets](#grouping-sets)
  - [Rollup](#rollup)
  - [Cube](#cube)
  - [Materialized Views](#materialized-views)
- [Suggested Repository Structure](#suggested-repository-structure)
- [Tools & Technologies](#tools--technologies)
- [Key Takeaways & Grading Summary](#key-takeaways--grading-summary)

---

## Project Overview

This repository demonstrates end-to-end data warehousing skills using **PostgreSQL** and **IBM Db2**. The capstone project simulates a real-world analytics engineering task for a solid waste management company operating across major cities in Brazil. 

Key engineering objectives accomplished in this coursework:
1. Designing a **star schema** using fact and dimension tables with surrogate keys (`_SK`).
2. Setting up a **staging area** and loading CSV datasets into PostgreSQL via pgAdmin.
3. Verifying data quality and normalizing operational attributes before warehouse ingestion.
4. Writing multi-dimensional analytical SQL queries using `GROUPING SETS`, `ROLLUP`, and `CUBE`.
5. Creating **materialized views** to store precomputed query results for faster business intelligence reporting.

---

## Course Structure & Key Concepts

### Module 1: Data Warehouses, Data Marts, and Data Lakes
- **Data Warehouses vs. Data Marts vs. Data Lakes vs. Data Lakehouses:**
  - *Data Lake:* Repository storing large volumes of structured, semi-structured, and unstructured data in its native format.
  - *Data Warehouse:* Centralized repository integrating cleaned, structured data from disparate sources for enterprise analytics.
  - *Data Mart:* A subject-specific subset sourced from a data warehouse, tailored to a particular business function or department.
- **Data Warehouse System Types:** Including pre-integrated hardware/software **appliances** offering high performance with low maintenance overhead.
- **Evaluation Criteria:** Assessing new data warehouse offerings using five essential criteria, including **Total Cost of Ownership (TCO)** considerations such as **data migration** costs and complexity.
- **Vendors & Spotlight:** Overview of popular data warehouse vendors, IBM Db2 Warehouse, and `watsonx.data`.

### Module 2: Designing, Modeling, and Implementing Data Warehouses
- **General Enterprise Architecture:** Built around three core layers — **Data Sources**, **ETL Layer**, and **Data Repository**.
- **Facts vs. Dimensions:**
  - *Fact tables* are dynamic, updated frequently with transactions/events, and store quantitative measurable metrics (e.g., `Wastecollected`, daily sales totals).
  - *Dimension tables* are relatively static and store descriptive attributes that provide context for facts (e.g., date, truck type, station/city).
- **Star vs. Snowflake Schemas:**
  - *Star Schema:* Denormalized dimension tables surrounding a single central fact table; simplifies queries and improves read performance.
  - *Snowflake Schema:* Normalized dimension tables decomposed into related sub-tables; reduces redundancy at the cost of more complex joins.
- **Staging Areas:** Implemented as a set of SQL tables in a relational database for data integration and normalization prior to loading. *(Not used for OLTP transactional operations or long-term historical storage.)*
- **OLAP Operations:** Slicing, dicing, drilling up/down, rolling up, and pivoting data cubes.

### Module 3: Final Assignment & IBM Db2 Labs
- **Practice & Final Project:** End-to-end design, loading, querying, and optimization of the Brazilian waste management data warehouse in PostgreSQL.
- **Optional IBM Db2 Labs:**
  - Activating an IBM Cloud trial account and provisioning an IBM Db2 service instance.
  - Generating Db2 service credentials and exploring the Db2 console.
  - Populating and querying a Db2 data warehouse using `CUBE`, `ROLLUP`, `GROUPING SETS`, and materialized tables/views.
  - Analyzing Db2 data with IBM Cognos Analytics.

---

## Final Project Scenario

A solid waste management company collects and recycles solid waste across major cities in Brazil using hundreds of trucks of varying types. The company needed a centralized data warehouse to generate management reports such as:

- Total waste collected **per year per city**
- Total waste collected **per month per city**
- Total waste collected **per quarter per city**
- Total waste collected **per year per truck type**
- Total waste collected **per truck type per city**
- Total waste collected **per truck type per station per city**

---

## Data Warehouse Architecture & Star Schema

The final warehouse uses a **Star Schema** centered on `FactTrips` surrounded by three dimension tables (`DimDate`, `DimStation`, and `DimWaste`).

### Schema Evolution (Initial vs. Revised)
In the lab workflow, the initial tables (`MyDimDate`, `MyDimWaste`, `MyDimZone`, `MyFactTrips`) were replaced with revised tables (`DimDate`, `DimStation`, `DimWaste`, `FactTrips`) due to **data format changes from operational issues** and to incorporate auto-incrementing **surrogate keys (`_SK`)** as primary/foreign keys.

```text
                ┌─────────────────────┐
                │      DimDate        │
                ├─────────────────────┤
                │ PK  dateid_SK       │
                │     dateid          │
                │     year            │
                │     quarter         │
                │     quarter_name    │
                │     month           │
                │     monthname       │
                │     day             │
                │     week            │
                │     weekday         │
                │     weekdayname     │
                └──────────┬──────────┘
                           │
                           │ 1:N
┌──────────────────┐       │       ┌──────────────────┐
│    DimStation    │       │       │     DimWaste     │
├──────────────────┤  1:N  ▼  1:N  ├──────────────────┤
