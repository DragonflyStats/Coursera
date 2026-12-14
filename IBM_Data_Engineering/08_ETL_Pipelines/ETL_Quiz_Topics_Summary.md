# Course Syllabus: Building Data Pipelines using Apache Airflow

This syllabus covers the design, configuration, execution, and monitoring of end-to-end Data Pipelines (ETL) using Apache Airflow and Shell scripting, based on the hands-on toll data processing assignment.

---

## Component 1: DAG Architecture and Configuration

### Section 1: DAG Default Arguments & Email Alerts

* **Default Arguments Configuration**: Defining `default_args` dictionary to establish baseline parameters across all pipeline tasks.


* **Task Retries & Execution Parameters**: Setting parameters such as `owner`, `start_date`, `retries`, and `retry_delay` using `timedelta`.


* **Email Notification Setup**: Configuring task failure and retry alerts via `email`, `email_on_failure`, and `email_on_retry` parameters.



### Section 2: DAG Definition & Scheduling

* **Instantiating the DAG**: Initializing `DAG` objects with parameters such as `dag_id` (`ETL_toll_data`), `default_args`, and `description`.
* **Schedule Interval**: Defining execution frequency using `schedule_interval` with `timedelta(days=1)` or standard `@daily` cron expressions.

---

## Component 2: Pipeline Data Processing Tasks

### Section 1: Data Unzipping & Extraction Tasks

* **Data Extraction (`unzip_data`)**: Decompressing archive files (`tolldata.tgz`) using `BashOperator` and `tar` commands.
* **CSV Data Extraction (`extract_data_from_csv`)**: Extracting specific delimited fields using shell utilities like `cut -d"," -f1,2,3,4`.
* **TSV Data Processing (`extract_data_from_tsv`)**: Processing tab-separated data files (`tollplaza-data.tsv`) and reformatting output into comma-separated files (`tsv_data.csv`).
* **Fixed-Width Format Extraction (`extract_data_from_fixed_width`)**: Parsing fixed-width text files (`payment-data.txt`) by slicing character ranges and formatting to CSV.

### Section 2: Consolidation & Transformation

* **Data Consolidation (`consolidate_data`)**: Merging disparate upstream datasets (`csv_data.csv`, `tsv_data.csv`, `fixed_width_data.csv`) side-by-side using shell tools like `paste -d,`.
* **Data Transformation (`transform_data`)**: Transforming extracted dataset values (e.g., converting strings in the `vehicle_type` field to uppercase using `tr` or `awk`) into final output targets.

---

## Component 3: Dependency Chaining and DAG Orchestration

### Section 1: Task Execution Dependency Chains

* **Bitshift Dependency Operators**: Sequencing task workflows using bitshift operators (`>>` / `<<`).
* **Linear Task Execution Order**: Implementing execution chains (`unzip_data >> extract_data_from_csv >> extract_data_from_tsv >> extract_data_from_fixed_width >> consolidate_data >> transform_data`).
* **Execution Guarantees**: Ensuring downstream tasks execute strictly after successful upstream completion under default trigger rules.

---

## Component 4: Deployment, CLI Management, and Monitoring

### Section 1: DAG Deployment via CLI

* **DAG Submission**: Deploying DAG Python files (`ETL_toll_data.py`) into the `$AIRFLOW_HOME/dags/` directory.
* **CLI Validation**: Listing and verifying submitted DAGs using CLI commands such as `airflow dags list`.

### Section 2: Airflow Web UI & Execution Verification

* **DAG Activation**: Unpausing newly submitted DAGs via the UI toggle button or CLI prior to execution.
* **Monitoring & Run History**: Monitoring active pipeline executions under the **DAG Runs**, **Graph View**, and **Grid/Tree View** UI sections.
* **Status Inspection**: Identifying active, successful, and failed task instances via visual UI status indicators.
