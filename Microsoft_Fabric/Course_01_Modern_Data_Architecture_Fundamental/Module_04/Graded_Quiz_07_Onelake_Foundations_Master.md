## Graded Quiz 7: OneLake Foundations Mastery

---

### Question 1

A data engineer designs a Microsoft Fabric solution using OneLake as its base. What advantage does this bring to how all Microsoft Fabric services interact with stored data? Select the best answer.

* **A.** Allocates a separate bucket for each workload
* **B.** Supports ingestion from SQL-based sources
* **C.** Makes sure that only flat files are stored in OneLake
* **D.** Provides a single, unified storage layer for all services

**Correct Answer:** **D**

**Explainer:** OneLake acts as the single logical data lake for all Fabric workloads, eliminating the need to maintain separate storage buckets for each engine or service.

---

### Question 2

A team reviews OneLake’s architectural documentation. What key mechanism lets users access the same data from several Microsoft Fabric services without copying the data? Select the best answer.

* **A.** Unified storage foundation built on Delta Lake
* **B.** Manual data duplication for every service
* **C.** Exclusive API for each service
* **D.** Scheduled data exports from each workspace

**Correct Answer:** **A**

**Explainer:** Storing data in open Delta Parquet format inside a single unified storage layer allows Spark, SQL, Real-Time Analytics, and Power BI Direct Lake to read the exact same copy of data with zero duplication.

---

### Question 3

A user wishes to create a diagram showing how OneLake connects domains, workspaces, and items in Microsoft Fabric. What is the best first step when planning the diagram? Select the best answer.

* **A.** Include all workspaces in the diagram.
* **B.** Focus on user permissions.
* **C.** Draw all the items including domains.
* **D.** Review the architecture documentation for component definitions.

**Correct Answer:** **D**

**Explainer:** Reviewing official documentation first ensures each component (Domains, Workspaces, Items) and its relationships are accurately defined before you begin drawing.

---

### Question 4

A data team creates workspaces for each department in Microsoft Fabric. Which action makes sure that good governance and security are provided? Select the best answer.

* **A.** Separate users by language for each workspace, for convenience.
* **B.** Assign permissions based on the geography for each workspace.
* **C.** Review the governance policy of the particular region for each workspace.
* **D.** Set up clear access roles and permission groups for each workspace.

**Correct Answer:** **D**

**Explainer:** Workspaces are the primary collaboration and security boundaries in Fabric; assigning least-privilege roles and permission groups ensures only authorized users can access or modify departmental data.

---

### Question 5

A Microsoft Fabric admin is about to finish workspace setup. Which final step ascertains proper initialization of OneLake for the workspace? Select the best answer.

* **A.** Accept notification messages related to workspace.
* **B.** Leave the default storage format blank.
* **C.** Confirm initialization of OneLake storage for the workspace.
* **D.** Remove the workspace description for privacy.

**Correct Answer:** **C**

**Explainer:** Verifying that OneLake storage is properly initialized ensures the workspace is ready to host Lakehouses, Warehouses, and other OneLake-backed items.

---

### Question 6

A company reorganizes its Microsoft Fabric platform so each product group has its own domain, each team has a workspace, and each project has specific data items. How does this hierarchy support effective management? Select the best answer.

* **A.** Reduces clarity as the number of workspaces grows
* **B.** Prevents delegated administration
* **C.** Requires every team to create its own separate OneLake
* **D.** Simplifies large-scale management

**Correct Answer:** **D**

**Explainer:** Structuring assets into Domains → Workspaces → Items mirrors organizational divisions, making it far easier to govern, discover, and delegate administration as the platform scales.

---

### Question 7

A large enterprise is structuring its Microsoft Fabric environment. They want a top-level organizational container to group all workspaces related to the Finance department, including those for accounting, payroll, and forecasting. What component of the OneLake hierarchy should they use for this purpose? Select the best answer.

* **A.** Workspace
* **B.** Item
* **C.** Domain
* **D.** Folder

**Correct Answer:** **C**

**Explainer:** Domains sit at the top of the OneLake hierarchy, grouping related workspaces under a broad business unit and enabling delegated domain-level governance.

---

### Question 8

A user wants to store both raw and processed data in OneLake. Which formats can OneLake natively support to enable flexible storage and processing? Select the best answer.

* **A.** Delta, Parquet, and Iceberg
* **B.** HTML and XML
* **C.** Microsoft-proprietary formats
* **D.** JPEG and PNG

**Correct Answer:** **A**

**Explainer:** OneLake supports open, interoperable analytical formats—including Delta Lake, Parquet, and Apache Iceberg—enabling seamless multi-engine access without vendor lock-in.

---

### Question 9

Why does OneLake allow conversion between Parquet, Delta, and Iceberg formats at the storage layer? Select the best answer.

* **A.** To limit users to using one data tool
* **B.** To work with scheduled batch jobs
* **C.** To make downstream processing easier
* **D.** To re-ingest before every tool switch

**Correct Answer:** **C**

**Explainer:** Supporting format interoperability at the storage layer lets different tools and downstream workloads consume data directly in their preferred format without manual re-ingestion.

---

### Question 10

A data engineer is performing a format conversion. They have a folder of raw CSV files and need to convert them into the more efficient Delta format for querying. Which Microsoft Fabric tool is commonly used to perform this type of data transformation and conversion within OneLake? Select the best answer.

* **A.** Power BI Desktop
* **B.** Spark Notebook
* **C.** OneLake File Explorer
* **D.** Workspace settings panel

**Correct Answer:** **B**

**Explainer:** Spark Notebooks (using PySpark or Spark SQL) are the primary tool in Fabric for reading raw CSV files from OneLake, transforming them, and writing them out as optimized Delta tables.

---

### Answer Key Summary

| Q# | Letter | Correct Answer |
| --- | --- | --- |
| **Q1** | **D** | Provides a single, unified storage layer for all services |
| **Q2** | **A** | Unified storage foundation built on Delta Lake |
| **Q3** | **D** | Review the architecture documentation for component definitions. |
| **Q4** | **D** | Set up clear access roles and permission groups for each workspace. |
| **Q5** | **C** | Confirm initialization of OneLake storage for the workspace. |
| **Q6** | **D** | Simplifies large-scale management |
| **Q7** | **C** | Domain |
| **Q8** | **A** | Delta, Parquet, and Iceberg |
| **Q9** | **C** | To make downstream processing easier |
| **Q10** | **B** | Spark Notebook |

**Compact Sequence:** `1: D | 2: A | 3: D | 4: D | 5: C | 6: D | 7: C | 8: A | 9: C | 10: B`
