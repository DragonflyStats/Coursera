# IBM Relational Database Administration (DBA): Back Up and Restore Databases

This practice assessment covers core principles and operational strategies for database backup and disaster recovery, including automated scheduling benefits, hot backup characteristics, point-in-time recovery requirements, differential versus incremental backup mechanisms, and essential key considerations for database restoration strategies.

---

## Summary of Answers

* **Question 1:** D — Less user impact
* **Question 2:** A — Has no impact on availability
* **Question 3:** D — Enable transaction logging
* **Question 4:** C — Differential backs up data since the last full backup, while incremental backs up data since the last backup of any type.
* **Question 5:** C — Validated backup files and functional restore plan

---

### Question 1

*Scheduling and automating database backups allows routine maintenance tasks to run during off-peak hours (e.g., overnight or during low-activity periods), significantly minimizing performance impact on end users.*

**Which of the following explains one reason that you should schedule or automate your backups?**

* **A.** Faster backup
* **B.** Save storage space
* **C.** Stop data loss
* **D.** **Less user impact** *(Correct)*

---

### Question 2

*A hot backup (also known as an online backup) is performed while the database remains fully operational and online, ensuring uninterrupted access for users and continuous availability in 24/7 production environments.*

**Which of these is a characteristic of hot backups?**

* **A.** **Has no impact on availability** *(Correct)*
* **B.** Stored on external drives
* **C.** Does not result in performance degradation for users
* **D.** Cannot be used in 24/7 environments

---

### Question 3

*Point-in-time recovery (PITR) relies on sequentially recording all committed database transactions; enabling continuous transaction logging (e.g., write-ahead logging or binary logging) is the foundational requirement to roll forward changes to an exact millisecond after restoring a full backup.*

**Full database backups restore data to the state it was in when the backup occurred. A way around this is to run a point-in-time backup/recovery. What is the first and most important step needed in point-in-time backups?**

* **A.** Apply new full backup recovery
* **B.** Run DML statements before backups
* **C.** Store multiple copies of full backup
* **D.** **Enable transaction logging** *(Correct)*

---

### Question 4

*Differential backups capture all data modified since the most recent full backup, whereas incremental backups capture only the data changed since the last backup of any type (full, differential, or incremental).*

**Which of these is true about differential and incremental backups?**

* **A.** They are essentially identical.
* **B.** Incremental backups back up user data, while differential backups back up tables.
* **C.** **Differential backs up data since the last full backup, while incremental backs up data since the last backup of any type.** *(Correct)*
* **D.** Incremental backups copy anything specified

---

### Question 5

*Having backup files alone is insufficient for disaster recovery; testing and validating that backup files are uncorrupted and maintaining a routinely tested, functional restore plan are critical to guaranteeing data recovery.*

**Which of these are important key considerations when using backup and restore?**

* **A.** Storage level snapshots
* **B.** Backup scheduling
* **C.** **Validated backup files and functional restore plan** *(Correct)*
* **D.** Correct cloud provider
