Here are the answers to the three multiple-choice questions along with a completed **Delta Harvest Analysis Table** (~350 words across the entries) ready to place in your Excel or Word deliverable (`M3L1_OneLakeExploration_[LastName].xlsx` or `.docx`).

---

### Multiple-Choice Answers

**Question 1**

> *A retail company wants to integrate unstructured sales data and historical purchase records using a unified storage system. Which OneLake feature best supports this integration?*

* **Correct Answer:** **Support for storing both structured and unstructured data**
* OneLake can store structured tables (e.g., Delta tables from historical purchases) alongside unstructured files (e.g., documents, logs, or raw sales files) within a single unified framework.



**Question 2**

> *Your team stores transaction records in Delta Tables and log files in Parquet format inside OneLake. What advantage does this provide?*

* **Correct Answer:** **Improves data performance and integrity**
* Delta and Parquet are open, columnar storage formats optimized for analytical query speed, compression, and ACID transaction guarantees—avoiding duplication while keeping data consistent.



**Question 3**

> *You need to ensure that only the finance department can access certain financial reports in OneLake. Which architectural feature helps with this requirement?*

* **Correct Answer:** **Applying access controls and permissions at the workspace or item level**
* Workspace- and item-level permissions let you restrict sensitive financial items strictly to authorized finance users without isolating the rest of the organization's data.



---

### Delta Harvest Analysis Table

*(Approximately 340 words across all six entries; 2–3 sentences per feature.)*

| OneLake Feature | Advantages for Delta Harvest |
| --- | --- |
| **Unified Access** | OneLake provides a single, organization-wide storage layer where Delta Harvest can combine historical crop yields, weather feeds, and real-time truck GPS telemetry without copying data across silos. Operations and analytics teams can query the same trusted datasets simultaneously from any Fabric experience, speeding up route optimization and spoilage-risk forecasting. |
| **Flexible Formats** | By supporting open formats like Delta Lake and Parquet alongside raw sensor payloads and unstructured documents, OneLake lets Delta Harvest ingest diverse data types without rigid upfront schema conversions. This flexibility allows teams to blend structured harvest tables with semi-structured GPS and weather streams as new IoT sensors or reporting needs emerge. |
| **Permissions** | Workspace- and item-level access controls allow Delta Harvest to isolate sensitive financial records—such as vendor payments and profit margins—strictly to the finance team. Meanwhile, logistics and warehouse staff retain the access they need to operational delivery and yield data, enforcing least-privilege security within the same platform. |
| **Versioning** | Built-in versioning (including Delta Lake time travel) preserves historical snapshots of harvest records, weather logs, and pricing tables as data updates continuously. If a GPS feed sends corrupted readings or a yield forecast needs auditing, engineers can inspect prior versions and roll back cleanly without losing historical context. |
| **Performance Options** | Columnar storage, automatic caching, and native optimization for Delta/Parquet formats keep analytical queries fast even when joining years of harvest history against high-velocity live truck telemetry. Low-latency performance ensures dispatchers can react to traffic delays or temperature spikes before produce spoils in transit. |
| **Data Governance** | Domains, lineage tracking, and centralized admin controls let Delta Harvest organize assets by business area (e.g., Supply Chain, Agronomy, Finance) with delegated oversight. Built-in governance ensures data remains discoverable, properly classified, and compliant as the distributor scales its fleet and supplier network. |

---

### Optional Additional Features to Mention in Your Reflection

If you want to answer the bonus prompt (*"Are there other benefits or features that you would add to this list?"*), consider adding one or two of these:

* **Shortcuts (Zero-Copy Virtualization):** Allows Delta Harvest to reference existing weather or partner data stored in external clouds (like Azure Data Lake Storage Gen2 or Amazon S3) directly inside OneLake without duplicating or moving the files.
* **End-to-End Integration with Real-Time Intelligence & Power BI:** Direct Lake mode lets dashboards visualize live GPS locations and spoilage alerts straight from OneLake without scheduled imports.
