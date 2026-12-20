# Final Exam: Introduction to Relational Databases (RDBMS)

This comprehensive assessment evaluates foundational knowledge across the entire course, covering data types, cloud database service models, DBMS architecture, PostgreSQL NoSQL capabilities, entity-attribute modeling, IBM Db2 analytic features, keys, indexing, constraints, database instances, MySQL and PostgreSQL tooling (`MySQL Workbench`, `DESCRIBE`, `mysqldump`, `pgAdmin`), and views.

## Summary of Answers

* **Question 1:** **C** — `BOOLEAN` *(Correct)*
* **Question 2:** **A** — Platform as a Service (PaaS) *(Marked incorrect on your submission — review the *Introduction to Relational Database Offerings* video)*
* **Question 3:** **B** — It contains an engine that compiles queries, retrieves data, and returns a result set. *(Correct)*
* **Question 4:** **D** — `JSON` *(Correct)*
* **Question 5:** **B** — The movie is an entity. *(Correct)*
* **Question 6:** **C** — Column Store *(Marked incorrect on your submission — review the *Db2* video)*
* **Question 7:** **D** — Social security number *(Correct)*
* **Question 8:** **D** — When a table is regularly accessed using a `SELECT` statement, but rows insert/update/delete scenarios are rare. *(Correct)*
* **Question 9:** **A** — Domain constraint *(Correct)*
* **Question 10:** **D** — It is possible to have more than one database within a single instance. *(Correct)*
* **Question 11:** **A** — `MySQL Workbench` *(Correct)*
* **Question 12:** **C** — `DESCRIBE` *(Correct)*
* **Question 13:** **C** — Specifies the username “root” when connecting to the server *(Correct)*
* **Question 14:** **B** — `pgAdmin` *(Correct)*
* **Question 15:** **D** — They limit access to sensitive data *(Correct)*

---

### Question 1

*Boolean data types store binary truth values—true or false—typically represented internally as `1` or `0`.*

**Which data type is most appropriate for true/false data?**

* **A.** `INT`
* **B.** `FLOAT`
* **C.** **`BOOLEAN`** *(Correct)*
* **D.** `CHAR`

---

### Question 2

*Cloud databases surged in popularity through Database-as-a-Service (DBaaS) offerings delivered under the Platform as a Service (PaaS) model, where the cloud provider manages infrastructure, patching, and database software while users focus on data and applications.*

**The surge in popularity of cloud databases over the past decade results from which cloud service model?**

* **A.** **Platform as a Service (PaaS)** *(Correct)*
* **B.** Software-as-a-Service (SaaS)
* **C.** Commercial databases
* **D.** Infrastructure as a Service (IaaS)

---

### Question 3

*In DBMS architecture, the data access layer houses the database engine that parses and compiles SQL queries, retrieves and processes underlying data, and returns the resulting dataset.*

**Which statement regarding the data access layer in a database management system software (DBMS) is true?**

* **A.** It is the place for storing the data.
* **B.** **It contains an engine that compiles queries, retrieves data, and returns a result set.** *(Correct)*
* **C.** It encapsulates the application and business logic.
* **D.** The client typically directly accesses it.

---

### Question 4

*PostgreSQL supports hybrid relational-NoSQL workloads by offering `JSON` for storing structured, hierarchical data (alongside `HSTORE` for non-hierarchical key-value pairs).*

**Which NoSQL functionality does PostgreSQL help to store hierarchical data?**

* **A.** Objects
* **B.** `EDB`
* **C.** `HSTORE`
* **D.** **`JSON`** *(Correct)*

---

### Question 5

*In an entity-attribute model, an entity represents the primary subject or object of focus (such as a movie), while attributes describe its properties (such as title, director, or release year).*

**Which statement is true about an entity-attribute model regarding a movie?**

* **A.** The movie is an attribute.
* **B.** **The movie is an entity.** *(Correct)*
* **C.** The movie is a primary key.
* **D.** The movie is a column.

---

### Question 6

*IBM Db2's Column Store organizes data by columns instead of rows, allowing analytic queries to scan only the specific columns requested rather than entire rows, significantly reducing I/O overhead and improving performance.*

**Which of the following Db2 features helps to improve performance and reduce overheads for analytic workloads by directing queries to specific columns?**

* **A.** The Common SQL Engine
* **B.** Data Skipping
* **C.** **Column Store** *(Correct)*
* **D.** Machine Learning Algorithms

---

### Question 7

*A primary key must uniquely identify every record in a table; attributes like copyright dates, authors, or street addresses can be shared by multiple records, whereas a Social Security number is designed to be unique.*

**Which of the following attributes is appropriate to use as a primary key?**

* **A.** Copyright date
* **B.** Author
* **C.** Street address
* **D.** **Social security number** *(Correct)*

---

### Question 8

*Indexes accelerate read (`SELECT`) operations but add maintenance overhead during writes (`INSERT`, `UPDATE`, `DELETE`); therefore, indexing works best on read-heavy tables with infrequent modifications.*

**In the given options, the situation best suited for indexing is:**

* **A.** With a table that often has rows inserted or updated
* **B.** When the database contains unstructured data
* **C.** When you need to delete the data
* **D.** **When a table is regularly accessed using a `SELECT` statement, but rows insert/update/delete scenarios are rare.** *(Correct)*

---

### Question 9

*A domain constraint enforces domain integrity by defining and restricting the permissible data types, formats, or set of values accepted by a column/attribute.*

**Which constraint among the following restricts the accepted values for an attribute?**

* **A.** **Domain constraint** *(Correct)*
* **B.** Unique constraint
* **C.** Null constraints
* **D.** Check constraint

---

### Question 10

*A database instance is the running database server environment and memory/process structure; most RDBMS platforms allow hosting multiple independent databases within a single instance.*

**Which statement is true regarding database instances?**

* **A.** They are logical groupings of objects within a database.
* **B.** They store a list of database users and their access permissions.
* **C.** They can share configuration files with other instances.
* **D.** **It is possible to have more than one database within a single instance.** *(Correct)*

---

### Question 11

*`MySQL Workbench` is an integrated visual desktop tool used for SQL development, administration, database design, modeling, and maintenance.*

**Which MySQL tool can you use to visually design a MySQL database?**

* **A.** **`MySQL Workbench`** *(Correct)*
* **B.** `mysql`
* **C.** `phpMyAdmin`
* **D.** `mysqladmin`

---

### Question 12

*The `DESCRIBE` statement displays a table's structural metadata, including column names, data types, nullability, and key constraints.*

**Which command do you use to show the structure of a table?**

* **A.** `SHOW`
* **B.** `DISPLAY`
* **C.** **`DESCRIBE`** *(Correct)*
* **D.** `REPRESENT`

---

### Question 13

*In `mysqldump`, the `-u` flag specifies the MySQL user account used to authenticate against the server—in this case, `root`.*

**What does the “`-u root`” option in this command do?**

```bash
mysqldump -u root employees > employeebackup.sql

```

* **A.** Uses the root directory to back up the database on the server
* **B.** Lists users who have access to the root directory
* **C.** **Specifies the username “root” when connecting to the server** *(Correct)*
* **D.** Uses the root directory to find the database file that is to be backed up

---

### Question 14

*`pgAdmin` is the standard open-source graphical management tool for connecting to, querying, and administering PostgreSQL databases.*

**What open-source graphical user interface (GUI) can you utilize to connect to a Postgres database?**

* **A.** `phpAdmin`
* **B.** **`pgAdmin`** *(Correct)*
* **C.** `Navicat`
* **D.** `PostgreSQL`

---

### Question 15

*Views act as virtual tables that expose only selected columns or rows, making them effective for simplifying queries and restricting direct user access to sensitive columns in underlying base tables.*

**Why are views useful?**

* **A.** They help identify data you want to work with
* **B.** They make it easier to join data in tables
* **C.** They help determine information system requirements throughout an organization
* **D.** **They limit access to sensitive data** *(Correct)*
