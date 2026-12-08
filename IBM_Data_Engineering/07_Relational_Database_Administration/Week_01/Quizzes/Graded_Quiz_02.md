# IBM Relational Database Administration (DBA): Server Objects and Hierarchy

This assessment covers key principles of RDBMS architecture and hierarchy, including default user schema mappings, MySQL system databases, storage group temperatures, tablespace container structures, and database partitioning concepts.

---

## Summary of Answers

* **Question 1:** A — User schema
* **Question 2:** A — Sys
* **Question 3:** A — Cold data
* **Question 4:** C — One or more containers store each tablespace
* **Question 5:** B — A relational database whose data is managed across multiple partitions is called a partitioned relational database.

---

### Question 1

*In database management systems, the default schema assigned to an active database session automatically defaults to the user schema corresponding to the username of the account currently logged on.*

**Which of the following schemas is the default schema?**

* **A.** **User schema** *(Correct)*
* **B.** Object schema
* **C.** Partition schema
* **D.** System schema

---

### Question 2

*MySQL includes four default system databases: `sys`, `mysql`, `information_schema`, and `performance_schema`, which together manage operational metadata, runtime performance metrics, security credentials, and system views.*

**Which of the following is one of the four MYSQL system databases?**

* **A.** **Sys** *(Correct)*
* **B.** Read-only table
* **C.** Database 1
* **D.** Catalog

---

### Question 3

*In tiered storage management, database storage groups organize data by access frequency: Hot data resides on fast media for frequent access, Warm data for moderate access, and Cold data on slower, low-cost media for rarely accessed data.*

**Some RDBMSs provide storage groups that let you organize data and storage based on data groups called Hot data, Warm data, and Cold data. Which temperature contains data that is accessed least frequently?**

* **A.** **Cold data** *(Correct)*
* **B.** Hot data
* **C.** Warm data
* **D.** Variable data

---

### Question 4

*A tablespace is a logical storage layer mapped to physical storage allocations; each tablespace is stored across one or more physical allocation units called containers (such as files, directories, or raw devices).*

**Which of the following describes the relationship between containers and tablespaces?**

* **A.** Containers store multiple tablespaces
* **B.** Tablespaces hold empty space inside containers
* **C.** **One or more containers store each tablespace** *(Correct)*
* **D.** Tablespaces store containers

---

### Question 5

*Database partitioning splits large tables into manageable logical subsets; when a relational database distributes data across multiple logical or physical partitions, it is categorized as a partitioned relational database.*

**Database partitions store subsets of data from very large databases. Which of the following is true?**

* **A.** Tables cannot be partitioned into multiple logical partitions.
* **B.** **A relational database whose data is managed across multiple partitions is called a partitioned relational database.** *(Correct)*
* **C.** Partitioning is used when little data is available.
* **D.** Each partition contains a copy of the entire set of data.
