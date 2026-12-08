# Module 2 Knowledge Corpus: Database Backup, Restore, Security & User Management

This module focuses on the core administrative procedures required to maintain database availability, resilience, data integrity, and access control.

---

## 1. Database Backup and Restoration Strategies

### Core Backup Methodologies

* **Full Backups:** Captures the entire database state at a specific point in time, serving as the baseline for all disaster recovery strategies.
* **Differential Backups:** Captures only the data modified since the last **full backup**, allowing faster recovery times than relying solely on incremental backups.
* **Incremental Backups:** Captures data modified since the **most recent backup of any type** (full, differential, or incremental), minimizing storage overhead during routine runs.
* **Hot (Online) vs. Cold (Offline) Backups:** Hot backups occur while the database is actively running and accessible, maintaining high availability for $24/7$ operational environments.

### Transaction Logging and Point-in-Time Recovery (PITR)

* **Continuous Transaction Logging:** Enabling continuous write-ahead or binary transaction logging (e.g., MySQL binary logs or PostgreSQL WAL) records all executed state-changing transactions.
* **Point-in-Time Recovery (PITR):** Combines a full database restore with sequential transaction log replay (e.g., via tools like `mysqlbinlog`) to reconstruct the database to an exact millisecond or operational transaction prior to a failure or data corruption event.

### Implementation Approaches

* **Logical Backups:** Exports database structures and records as SQL statements or structured data files (e.g., using `mysqldump` or `pg_dump`), enabling high portability across database instances.
* **Physical Backups:** Copies physical files, data directories, or raw storage volumes directly (e.g., directory copies or containerized volume extraction via Docker), allowing faster restore times for large databases.
* **Data Portability:** Techniques for exporting and loading data formats across lightweight and cloud platforms (such as Datasette and IBM Db2 on Cloud).

### Operational Best Practices & Policies

* **Automated Scheduling:** Automating backup schedules reduces execution during peak operational hours, minimizing user impact and performance degradation.
* **Validation & Testing:** Routinely testing backup integrity and maintaining a functional, validated restoration procedure to ensure data recoverable in emergency scenarios.

---

## 2. Database Security, Access Control, and Administration

### Identity and Access Management (IAM)

* **Users:** Provisioning individual database user accounts with authenticated credentials and mandatory password management/reset policies.
* **Groups and Roles:** Aggregating permissions into logical administrative roles and user groups to implement structured, maintainable access frameworks.
* **Access Control & Privileges:** Granting and revoking explicit object-level and system-level privileges to enforce the Principle of Least Privilege across databases, tables, and system catalogs.

### Data Protection and Compliance

* **Data Encryption:** Protecting data at rest (storage encryption) and data in transit (TLS/SSL communication channels) against unauthorized interception and exposure.
* **Auditing and Activity Monitoring:** Tracking and reviewing system logs, administrative actions, and user queries to maintain compliance, detect security anomalies, and support operational auditing.
* **Multi-Platform Administration:** Implementing platform-specific user access, security configurations, and administrative commands across MySQL, PostgreSQL, and IBM Db2 environments.
