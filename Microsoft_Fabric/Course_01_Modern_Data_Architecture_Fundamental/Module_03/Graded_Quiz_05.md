Here are the answers to the three multiple-choice questions along with a completed **Fabric Compute Engine Selection Matrix** ready for your submission.

---

### Multiple-Choice Answers

**Question 1**

> *Scenario: A company receives hourly batch uploads of sales data and needs to generate daily reports. Which compute engine supports efficient batch processing for these needs?*

* **Correct Answer:** **SQL engine**
* Structured batch sales data and daily reporting aggregations are the core strength of the SQL engine, which optimizes T-SQL batch queries efficiently and cost-effectively.



**Question 2**

> *Scenario: A web service logs thousands of user interactions every minute. The business needs near real-time analytics for fraud detection. Which Fabric engine offers the best fit?*

* **Correct Answer:** **Real-Time Analytics engine**
* Fraud detection requires continuous streaming ingestion and low-latency (sub-second) pattern detection, which the Real-Time Analytics engine is purpose-built to handle.



**Question 3**

> *Scenario: An organization processes 2-5 TB weekly batches of unstructured partner data requiring multi-stage transformations and schema mapping. Which engine best aligns with these requirements?*

* **Correct Answer:** **Spark engine**
* Large-scale (multi-terabyte), unstructured/semi-structured data requiring complex multi-stage ETL transformations and schema mapping aligns directly with Apache Spark's distributed processing framework.



---

### Fabric Compute Engine Selection Matrix

| Scenario | Best Compute Engine | Technical Justification | Alternative Considerations |
| --- | --- | --- | --- |
| **Daily Sales Reports** *(500 GB daily batch; structured CSV/database exports; aggregations; 4-hour latency tolerance)* | **SQL engine** | The SQL engine is optimized for structured, relational batch workloads and T-SQL aggregations, easily completing a 500 GB daily summary well within the 4-hour SLA. It delivers strong query performance and lower compute overhead than spinning up a distributed cluster for straightforward tabular reporting. | If the daily reports later require heavy cleansing of unstructured fields, complex Python/ML logic, or rapid data growth into multi-terabyte volumes, moving the transformation layer to the **Spark engine** would provide better scalability. |
| **User Interaction Stream** *(10,000 events/sec; semi-structured JSON; real-time fraud detection; sub-second latency)* | **Real-Time Analytics engine** | Purpose-built for high-velocity, continuous event ingestion, the Real-Time Analytics engine handles 10,000 JSON events per second with sub-second query latency. This enables immediate pattern detection and alerting so suspicious transactions can be blocked before they complete. | If the business relaxes its latency requirement from sub-second fraud blocking to hourly or daily behavioral summaries, batching the logs into the **Spark engine** would reduce continuous streaming compute costs. |
| **Partner Data Files** *(2–5 TB weekly batch; unstructured/nested JSON & mixed formats; complex multi-stage ETL; 24-hour latency)* | **Spark engine** | Spark's distributed computing architecture excels at parallelizing heavy, multi-stage transformations, data quality checks, and schema mapping across 2–5 TB of nested or unstructured files. Because the batch runs weekly with a 24-hour window, spinning up Spark clusters on demand maximizes throughput while keeping idle costs at zero. | Once the partner data is cleaned, flattened, and written into structured Delta tables, downstream reporting teams can use the **SQL engine** for fast, cost-effective BI querying and ad-hoc aggregation. |

---

### Quick Reflection Points (Step 3 Check)

* **Workload alignment:** Each selection matches the core triad of **volume** (500 GB vs. 2–5 TB), **velocity/latency** (sub-second vs. hours), and **structure** (tabular SQL vs. JSON streams vs. nested/unstructured files).
* **Additional factors worth weighing:** Beyond technical specs, real-world selection should also account for **team skillset** (T-SQL analysts vs. PySpark/Scala engineers), **cost governance** (pay-per-query/cluster auto-termination vs. always-on streaming capacity), **ecosystem integration** (Direct Lake for Power BI), and **compliance/security** requirements.
