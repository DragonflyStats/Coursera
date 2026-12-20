## **Module 3: MySQL and PostgreSQL** 

### Module 3 Overview: MySQL and PostgreSQL

Module 3 shifts from general relational database theory to hands-on proficiency with two of the most widely used open-source RDBMS platforms: **MySQL** and **PostgreSQL**. Rather than treating them purely conceptually, the module walks learners through creating databases and tables, loading real-world data, enforcing keys and constraints, building views, and navigating both command-line interfaces (CLIs) and graphical management tools (**phpMyAdmin** for MySQL and **pgAdmin** for PostgreSQL). It also emphasizes practical skills like streamlining data retrieval and protecting sensitive data.

---

### 1. Working with MySQL

The first half of Module 3 focuses on setting up, populating, and structuring relational databases in **MySQL** using two complementary interfaces:

* **Getting Started & CLI Operations:** Learners use the MySQL command-line interface to connect to a database server, create new databases, explore existing schemas, execute queries, and restore or dump/backup table structures and data.


* **Creating & Populating Tables:** The module covers defining table structures using SQL DDL and loading external datasets into MySQL tables.
* **Using phpMyAdmin:** Alongside the command line, learners use **phpMyAdmin**—a web-based graphical administration tool for MySQL—to create tables, configure columns, and import CSV data (such as uploading `product_info_m-view.csv` via the **Import** tab into a `coffee_shop_products` database).


* **Keys & Constraints in MySQL:** Practical exercises demonstrate how to define primary keys, foreign keys, and integrity constraints directly within phpMyAdmin to enforce valid relationships across tables.

---

### 2. Working with PostgreSQL

The second half of Module 3 mirrors these workflows in **PostgreSQL**, introducing its native tooling and object types:

* **PostgreSQL Command Line & Database Setup:** Learners practice initializing databases, creating tables, and loading data via the PostgreSQL CLI (`psql`).
* **pgAdmin Administration:** Using **pgAdmin** (PostgreSQL's graphical management interface), learners navigate the server hierarchy (`Servers` → `Databases` → `Schemas` → `public` → `Tables`), run SQL scripts in the Query Tool, inspect database objects, and generate or manage Entity-Relationship Diagrams (ERDs).


* **Views:** The module introduces **views** as saved SQL queries that act as virtual tables. By exposing only selected columns or filtered rows—such as limiting employee records or hiding sensitive fields—views streamline data retrieval, simplify complex multi-table joins, and help secure sensitive data without duplicating underlying storage.



---

### 3. Securing Data & Streamlining Retrieval

Across both MySQL and PostgreSQL, Module 3 ties technical tasks back to everyday data engineering and administration practices:

* **Data Loading Techniques:** Understanding when to use CLI scripts versus GUI import wizards (`phpMyAdmin` / `pgAdmin`) to populate tables accurately and efficiently.


* **Access & Abstraction:** Leveraging views to present clean, task-specific subsets of data to end users while shielding underlying table structures and sensitive attributes.

---

### 4. Related Administration Topics in Your Notebook (Monitoring & Optimization)

(Note: Your notebook also contains Module 3 assessment materials from the companion **IBM Relational Database Administration (DBA)** course covering **Monitoring and Optimization**.)
If you are also reviewing the DBA course's Module 3, the core concepts include:

* **Reactive vs. Proactive Monitoring:** Reactive monitoring investigates issues *after* an incident occurs (such as a database security breach), whereas proactive monitoring uses automated background processes, health scripts, and alerts to detect and resolve issues before downtime happens.
* **Index Types:** Understanding that **secondary indexes** are non-clustered indexes built on non-primary fields and allow duplicate (non-unique) values.
* **Locked Objects Metric:** Tracking resources or tables currently held exclusively by active transactions, which prevents pending queries from completing until the lock is released.
* **Platform Optimization Utilities:** Using DBMS-specific maintenance commands—`OPTIMIZE TABLE` (MySQL), `VACUUM` and `REINDEX` (PostgreSQL), and `RUNSTATS` and `REORG` (IBM Db2).



---

### Coursework & Assessments in Module 3

* **Hands-on Labs (MySQL):**
* Getting Started with MySQL Command Line
* Create Tables and Load Data in MySQL using `phpMyAdmin`
* Keys and Constraints in MySQL using `phpMyAdmin`


* **Hands-on Labs (PostgreSQL):**
* Getting Started with PostgreSQL Command Line
* Create Tables and Load Data in PostgreSQL using `pgAdmin`
* Views in PostgreSQL


* **Quizzes:**
* *MySQL* (Practice & Graded)
* *PostgreSQL* (Practice & Graded)
