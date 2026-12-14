# IBM: ETL and Data Pipelines with Shell, Airflow, and Kafka

This assessment covers core concepts of ETL (Extract, Transform, Load) pipelines, workflow orchestration using Apache Airflow, shell scripting, batch processing, and commercial versus open-source data pipeline tools.

---

## Summary Answer Key

* **Question 1:** B — Apache Airflow is a workflow orchestration tool.
* **Question 2:** C — Extraction
* **Question 3:** B — Batch processing intervals can be triggered by events.
* **Question 4:** A — shebang
* **Question 5:** A — Popular commercial ETL tools.
* **Question 6:** A — siloed
* **Question 7:** D — Overall accuracy of the ETL workflow has been a more important requirement than speed.
* **Question 8:** C — Normalizing: Converting data to common units
* **Question 9:** B — A scanned medical document
* **Question 10:** C — crontab

---

### Question 1

*Apache Airflow is an open-source workflow management platform that allows developers to programmatically author, schedule, and monitor workflows as Directed Acyclic Graphs (DAGs) using Python code.*

**Select the correct statement regarding Apache Airflow.**

* **A.** Apache Airflow represents the workflow in DAGs, but not in code.
* **B.** **Apache Airflow is a workflow orchestration tool.** *(Correct)*
* **C.** Apache Airflow is a well-known commercial tool.
* **D.** Apache Airflow tasks can be expressed as Python, but not Bash.

---

### Question 2

*The ETL lifecycle follows a strict linear sequence beginning with pulling raw data from source systems, modifying it according to business logic, and loading it into a target storage system.*

**What is the first stage of the ETL process?**

* **A.** Cleaning
* **B.** Loading
* **C.** **Extraction** *(Correct)*
* **D.** Transformation

---

### Question 3

*While batch processing often operates on fixed schedules (such as nightly or weekly runs), batch execution intervals can also be event-triggered when predefined thresholds or file availability conditions are met.*

**Select the correct statement regarding batch processing.**

* **A.** Batch processing triggers are rarely on demand.
* **B.** **Batch processing intervals can be triggered by events.** *(Correct)*
* **C.** Data is processed in batches, usually on a weekly schedule.
* **D.** When an event of interest occurs, such as an intruder alert, the interval would be periodic.

---

### Question 4

*The shebang (`#!/bin/bash`) line at the very top of a text file tells the operating system's script executor which interpreter to use to execute the script.*

**Bash uses _____ to turn your file into a Bash shell script.**

* **A.** **shebang** *(Correct)*
* **B.** `crontab`
* **C.** `getstat`
* **D.** `loadstat`

---

### Question 5

*SQL Server Integration Services (SSIS), Amazon Redshift, IBM InfoSphere Information Server, and Oracle GoldenGate are enterprise-grade, proprietary platforms requiring vendor licenses, classifying them as commercial ETL tools.*

**SSIS, Amazon Redshift, IBM InfoSphere Information Server, and Oracle GoldenGate are examples of _____.**

* **A.** **Popular commercial ETL tools.** *(Correct)*
* **B.** Popular commercial ELT tools.
* **C.** Popular open-source ELT tools.
* **D.** Popular open-source ETL tools.

---

### Question 6

*Enterprise data often resides in isolated, non-communicating operational databases known as data silos; ETL pipelines serve to unify these disparate sources into a central enterprise warehouse.*

**ETL pipelines are frequently used to integrate data from disparate and usually _____ systems within the enterprise.**

* **A.** **siloed** *(Correct)*
* **B.** batched
* **C.** aggregating
* **D.** simultaneous

---

### Question 7

*Traditional batch ETL pipelines prioritize absolute data correctness, auditability, and precise analytical accuracy over real-time processing speed.*

**Select the correct statement regarding ETL workflows as data pipelines.**

* **A.** With conventional ETL pipelines data is processed in real time.
* **B.** Bottlenecks within the pipeline can often be handled by anonymizing slower tasks.
* **C.** Data is fed through a data pipeline in large packets.
* **D.** **Overall accuracy of the ETL workflow has been a more important requirement than speed.** *(Correct)*

---

### Question 8

*Data normalization scales or standardizes numerical inputs into consistent standard scales or common measurement units across all records.*

**Which of these transformations is correctly described?**

* **A.** Cleaning: merging disparate data sources
* **B.** Data Structuring: Fixing any errors or missing values
* **C.** **Normalizing: Converting data to common units** *(Correct)*
* **D.** Sorting: selecting only what is needed

---

### Question 9

*The loading phase targets structured data destinations such as data warehouses, spreadsheets, or relational databases; unstructured physical artifacts like scanned medical documents serve as raw extraction sources, not load targets.*

**Which of these is NOT an example of a system in the data load phase?**

* **A.** A comma separated file
* **B.** **A scanned medical document** *(Correct)*
* **C.** An Excel spreadsheet
* **D.** A data warehouse

---

### Question 10

*The Unix utility `crontab` (cron table) is the standard job scheduler used in Unix-like operating systems to run shell commands or scripts periodically at fixed times, dates, or intervals.*

**ETL jobs can be run on a schedule using _____.**

* **A.** `shebang`
* **B.** `getstat`
* **C.** **`crontab`** *(Correct)*
* **D.** `loadstat`
