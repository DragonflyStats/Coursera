###### Summary Answer Key

1. C
2. A
3. D
4. B
5. A
6. B
7. C
8. B
9. B
10. B
11. C
12. A
13. D
14. B
15. D
16. D
17. C
18. C
19. D
20. D
21. D
22. C
23. A
24. C
25. A

---

##### Question 1

1. **Question Restatement:** In which phase of the database lifecycle does the database administrator work on logical and physical design?


2. **Options Listing:**
* A. Requirements analysis


* B. Monitor and maintain


* C. Design and plan


* D. Implementation




3. **Correct Answer Indication:** **C. Design and plan**


4. **Explanation/Rationale:** The database development lifecycle begins with requirements analysis to understand user needs, followed by the design phase where conceptual, logical, and physical database models are created. Therefore, logical and physical design activities fall directly under the design and planning phase.



---

##### Question 2

1. **Question Restatement:** Which of the following database objects defines a set of actions performed in response to an insert, update, or delete on a specified table?


2. **Options Listing:**
* A. Trigger


* B. Constraint


* C. Event


* D. Index




3. **Correct Answer Indication:** **A. Trigger**


4. **Explanation/Rationale:** A database trigger is a specialized stored procedure that executes automatically in response to specific data manipulation language (DML) events—such as `INSERT`, `UPDATE`, or `DELETE`—performed on a table. Constraints enforce data validity rules, indexes accelerate query performance, and events manage scheduled tasks.



---

##### Question 3

1. **Question Restatement:** What is the first step to modify the configuration of an on-premises relational database?


2. **Options Listing:**
* A. Stop the database service.


* B. Start the database service.


* C. Monitor the configuration settings.


* D. Modify the configuration file.




3. **Correct Answer Indication:** **D. Modify the configuration file.**


4. **Explanation/Rationale:** To change the configuration of an on-premises relational database, you must first edit or modify the underlying configuration parameters (such as configuration files or settings parameters) before restarting or applying changes.



---

##### Question 4

1. **Question Restatement:** Database partitions store subsets of data from very large databases. Which of the following environments commonly use partitions?


2. **Options Listing:**
* A. Users’ personal storage


* B. Data analysis for BI


* C. Customer directories


* D. Classroom grades




3. **Correct Answer Indication:** **B. Data analysis for BI**


4. **Explanation/Rationale:** Database partitioning is an architectural technique designed to improve performance, manageability, and availability in large databases. It is most commonly utilized in heavy analytical environments, such as Data Warehousing and Business Intelligence (BI) systems, where massive historical datasets are queried and aggregated.



---

##### Question 5

1. **Question Restatement:** Which of the following key considerations is perhaps the most important?


2. **Options Listing:**
* A. Backup scheduling


* B. Validate backups


* C. Storage level snapshots


* D. Secure back up files




3. **Correct Answer Indication:** **A. Backup scheduling**


4. **Explanation/Rationale:** While validating, securing, and utilizing storage-level snapshots are all vital components of a robust disaster recovery plan, establishing a consistent and reliable **backup schedule** is fundamental. Without a proper schedule dictating how often full, incremental, or differential backups occur, data freshness and continuity cannot be guaranteed.



---

##### Question 6

1. **Question Restatement:** What does a database management system (DBMS) use transaction logs to do?


2. **Options Listing:**
* A. Monitor other logs in the system


* B. Keep track of all transactions that change or modify the database


* C. Keep track of all the users that access the database


* D. Record system or hardware failures




3. **Correct Answer Indication:** **B. Keep track of all transactions that change or modify the database**


4. **Explanation/Rationale:** Transaction logs (or write-ahead logs) are dedicated files where a database management system records all changes (`INSERT`, `UPDATE`, `DELETE`) made to the database. They are critical for ensuring ACID compliance, allowing the system to perform rollbacks during failures or roll-forwards during recovery processes.



---

##### Question 7

1. **Question Restatement:** What is one advantage of differential backups over full backups?


2. **Options Listing:**
* A. Greater data security


* B. Simpler restore method


* C. Quicker backup process


* D. Better file integrity




3. **Correct Answer Indication:** **C. Quicker backup process**


4. **Explanation/Rationale:** A full backup captures all data every time it runs, which takes longer and requires more storage space. A differential backup only backs up data that has changed since the last *full* backup. Because it processes a smaller subset of data, the differential backup process is significantly faster than performing a full backup.



---

##### Question 8

1. **Question Restatement:** Assume that a particular database issue, should it occur, is important but does not require your immediate attention. Which automated database feature should you use to inform you when this issue occurs?


2. **Options Listing:**
* A. Notifications


* B. Alerts


* C. Traces


* D. Reports




3. **Correct Answer Indication:** **B. Alerts**


4. **Explanation/Rationale:** Database management systems use **alerts** (often configured via tools like SQL Server Agent or monitoring systems) to automatically notify administrators when specific events, errors, or performance thresholds occur. This allows DBAs to track important issues without needing to constantly watch live dashboards.



---

##### Question 9

1. **Question Restatement:** Which security method ensures that each user has the appropriate level of access to objects and data?


2. **Options Listing:**
* A. Encryption


* B. Authorization


* C. Auditing


* D. Authentication




3. **Correct Answer Indication:** **B. Authorization**


4. **Explanation/Rationale:** Authorization is the security process that determines what permissions, roles, and access levels a verified user has to specific database objects and data. While authentication verifies *who* the user is, authorization governs *what* they are allowed to see or do. Encryption protects data confidentiality, and auditing tracks system activities.



---

##### Question 10

1. **Question Restatement:** When creating a backup and restore policy, you must determine an appropriate schedule. Which of the following factors should impact your decision regarding this schedule?


2. **Options Listing:**
* A. Time of day that users commonly access the data


* B. Impact of data loss on your business


* C. Sensitivity and proprietary nature of the data


* D. Use of manual or automated backup




3. **Correct Answer Indication:** **B. Impact of data loss on your business**


4. **Explanation/Rationale:** The frequency and schedule of a backup policy are primarily driven by business requirements, specifically metrics like the Recovery Point Objective (RPO) and Recovery Time Objective (RTO). The potential impact of data loss on business operations (e.g., financial loss or operational downtime) dictates how often backups must be taken to minimize acceptable data loss.



---

##### Question 11

1. **Question Restatement:** When you first create a database user, how many permissions will the user generally have by default?


2. **Options Listing:**
* A. The user will have just one permission.


* B. The user will have all existing permissions.


* C. The user will have few or no permissions.


* D. The user will have up to five permissions.




3. **Correct Answer Indication:** **C. The user will have few or no permissions.**


4. **Explanation/Rationale:** In accordance with the principle of least privilege, newly created database users are assigned minimal or zero default permissions. Administrators must explicitly grant specific roles or privileges required for the user to perform their tasks.



---

##### Question 12

1. **Question Restatement:** Which of the following statements can you use to remove privileges granted to a user?


2. **Options Listing:**
* A. REVOKE


* B. GRANT


* C. UPDATE


* D. DELETE




3. **Correct Answer Indication:** **A. REVOKE**


4. **Explanation/Rationale:** In SQL, the `REVOKE` statement is used to remove previously granted access privileges or roles from a database user. Conversely, `GRANT` assigns privileges, while `UPDATE` and `DELETE` are DML commands used for modifying or removing table rows.



---

##### Question 13

1. **Question Restatement:** Which of these is NOT a common command for managing storage engines in MySQL?


2. **Options Listing:**
* A. `SHOW ENGINES`


* B. `CREATE TABLE`


* C. `ALTER TABLE`


* D. `CREATE ENGINE`




3. **Correct Answer Indication:** **D. `CREATE ENGINE**`


4. **Explanation/Rationale:** In MySQL, storage engines (like InnoDB or MyISAM) are pre-installed or plugged into the server. You use `SHOW ENGINES` to view available engines, and `CREATE TABLE ... ENGINE = ...` or `ALTER TABLE ... ENGINE = ...` to specify or change a table's storage engine. There is no `CREATE ENGINE` SQL command.



---

##### Question 14

1. **Question Restatement:** Which of the following is an action you can take to help you identify potential future attacks, such as brute force attempts, on your system?


2. **Options Listing:**
* A. Testing and monitoring the security of applications


* B. Tracking failed attempts to access the database


* C. Implementing strong encryption for all data


* D. Using data masking to anonymize user data




3. **Correct Answer Indication:** **B. Tracking failed attempts to access the database**


4. **Explanation/Rationale:** Monitoring and logging failed login or access attempts is a primary method for detecting malicious reconnaissance or active brute force attacks, where attackers repeatedly try invalid credentials. Encryption and data masking protect data confidentiality rather than directly tracking unauthorized access attempts.



---

##### Question 15

1. **Question Restatement:** What is the simplest form of encryption?


2. **Options Listing:**
* A. Full disk encryption


* B. Asymmetric encryption


* C. Transparent data encryption


* D. Symmetric encryption




3. **Correct Answer Indication:** **D. Symmetric encryption**


4. **Explanation/Rationale:** Symmetric encryption is considered the simplest and fastest form of encryption because it uses a single shared secret key for both encrypting and decrypting data. In contrast, asymmetric encryption uses a complex key pair, and full disk or transparent data encryption involve higher-level architectural layers built on top of underlying cryptographic primitives.



---

##### Question 16

1. **Question Restatement:** In which form of encryption is encryption and decryption invisible to users because the database handles both tasks?


2. **Options Listing:**
* A. Symmetric encryption


* B. Advanced encryption


* C. Asymmetric encryption


* D. Transparent data encryption




3. **Correct Answer Indication:** **D. Transparent data encryption**


4. **Explanation/Rationale:** Transparent Data Encryption (TDE) is a database security feature that performs real-time I/O encryption and decryption of data and log files automatically at the storage level. Because the database engine handles cryptographic operations transparently, application users and queries do not require any modifications to access the data.



---

##### Question 17

1. **Question Restatement:** What is one reason that you need to monitor database performance at different levels?


2. **Options Listing:**
* A. Ensuring proper authorization


* B. Verifying data masking


* C. Maintaining service agreements


* D. Recovering lost data




3. **Correct Answer Indication:** **C. Maintaining service agreements**


4. **Explanation/Rationale:** Monitoring database performance across different architectural tiers (hardware, operating system, database engine, and queries) is essential for diagnosing bottlenecks, ensuring optimal responsiveness, and meeting established Service Level Agreements (SLAs) or service commitments. Security controls and disaster recovery tasks serve separate functions.



---

##### Question 18

1. **Question Restatement:** Which MySQL server log records connections and queries received from clients?


2. **Options Listing:**
* A. Slow query log


* B. Relay log


* C. General query log


* D. Error log




3. **Correct Answer Indication:** **C. General query log**


4. **Explanation/Rationale:** The **general query log** in MySQL is a comprehensive record that captures when clients connect or disconnect and logs every SQL query received from them. By contrast, the slow query log tracks queries that exceed execution time thresholds, the error log records server diagnostic issues, and the relay log stores incoming replication events.



---

##### Question 19

1. **Question Restatement:** Which tool captures historical information about specific database operations that occur over a given time period?


2. **Options Listing:**
* A. Monitoring tables


* B. Monitoring clients


* C. Snapshot monitors


* D. Event monitors




3. **Correct Answer Indication:** **D. Event monitors**


4. **Explanation/Rationale:** Event monitors are specifically designed to capture information and historical details as specific database events or operations take place over time. In contrast, snapshot monitors provide a point-in-time view or a "snapshot" of the database state at a single moment rather than continuous historical tracking.



---

##### Question 20

1. **Question Restatement:** What is the automated database task that determines how efficient the database system is?


2. **Options Listing:**
* A. Trace file cleanup


* B. Schema object check


* C. Database configuration check


* D. Database health check




3. **Correct Answer Indication:** **D. Database health check**


4. **Explanation/Rationale:** A database health check is an automated or routine assessment task used by administrators to evaluate overall system performance, resource utilization, and operational efficiency. Configuration checks focus on parameter settings, while health checks evaluate overall system efficiency and well-being.



---

##### Question 21

1. **Question Restatement:** In PostgreSQL, what does the `VACUUM` command do?


2. **Options Listing:**
* A. Reorganizes physical storage of table data


* B. Reports statistics about a table


* C. Reconstructs table rows and compacts data


* D. Reclaims lost storage space on a table




3. **Correct Answer Indication:** **D. Reclaims lost storage space on a table**


4. **Explanation/Rationale:** In PostgreSQL, when rows are deleted or updated, the old versions of those rows are left behind as dead tuples. The `VACUUM` command is used to reclaim this unoccupied, lost storage space, making it available for reuse by future inserts and updates.



---

##### Question 22

1. **Question Restatement:** There are a few core principles to consider when designing indexes. Which core principle involves knowing what data type is contained in the index?


2. **Options Listing:**
* A. Understand how database is used


* B. Understand the most frequently used queries


* C. Understand characteristics of columns


* D. Determine best location to store index




3. **Correct Answer Indication:** **C. Understand characteristics of columns**


4. **Explanation/Rationale:** When designing indexes, evaluating the **characteristics of columns** involves analyzing their data types, length, nullability, and cardinality. Knowing the data type is critical because it dictates what type of index structure (such as B-tree, Hash, or GiST) is appropriate and efficient.



---

##### Question 23

1. **Question Restatement:** Server configuration issues can severely affect performance and operations. Which of the following issues can require software patches?


2. **Options Listing:**
* A. Bugs in OS or RDBMS


* B. Out of disk space


* C. Disk fragmentation


* D. Improper storage configuration




3. **Correct Answer Indication:** **A. Bugs in OS or RDBMS**


4. **Explanation/Rationale:** Software bugs embedded within an operating system (OS) or a relational database management system (RDBMS) typically require official vendor updates, fixes, or **software patches** to resolve. In contrast, out-of-disk space, disk fragmentation, and improper storage configurations are resolved through resource management, defragmentation, and administrative reconfiguration.



---

##### Question 24

1. **Question Restatement:** There are several types of logs that are more accessed for SQL Server. Which of the following logs tracks all database configuration changes?


2. **Options Listing:**
* A. Event log


* B. Error log


* C. Default Trace log


* D. Object log




3. **Correct Answer Indication:** **C. Default Trace log**


4. **Explanation/Rationale:** In Microsoft SQL Server, the **Default Trace** captures a wide range of server-level events and configuration changes (such as database auto-grow events, security changes, and configuration alterations) over time. While the error log tracks server startup, shutdown, and error messages, the Default Trace log is specifically utilized to audit structural and configuration modifications.



---

##### Question 25

1. **Question Restatement:** What is compliance?


2. **Options Listing:**
* A. Making sure your database practices follow all applicable laws, regulations, and industry standards


* B. Adhering to transparent practices


* C. Making sure your data will fit into your planned database


* D. Using secure archiving




3. **Correct Answer Indication:** **A. Making sure your database practices follow all applicable laws, regulations, and industry standards**


4. **Explanation/Rationale:** Database compliance refers to the practice of ensuring that data management, storage, security, and access controls align with external regulatory frameworks (such as GDPR, HIPAA, or PCI-DSS) and industry standards to protect sensitive information and avoid legal penalties.



---

##### Appendix

The questions examined in this assessment cover fundamental principles of database management systems (DBMS), the database lifecycle, and physical storage optimization techniques. They test an understanding of how relational databases are planned, structured, maintained, and optimized through administrative routines such as index design, space reclamation (`VACUUM`), and server log analysis.

Furthermore, the evaluation addresses core database architecture objects, automated monitoring tools, backup strategies, and security frameworks. Understanding user access control (authentication versus authorization, `GRANT`/`REVOKE` privileges, and the principle of least privilege), cryptographic defenses (symmetric encryption and Transparent Data Encryption), backup policies (scheduling and differential backups), and regulatory compliance is essential for database administrators and developers to build efficient, secure, and robust data storage systems.
