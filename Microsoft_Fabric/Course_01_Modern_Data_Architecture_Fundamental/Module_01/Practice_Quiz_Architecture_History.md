# Modern Data Architecture Fundamentals — Quiz Review

### Question 1

A company in the 1980s found its central mainframe computer was very expensive. Only a few specialists could use it. The company wanted more employees to access company data on their personal computers to make better business decisions. What architectural shift was driven by the business need for lower costs and wider data access? Select the best answer.

* **A.** Client-Server to Big Data
* **B.** Data Warehouse to Data Lake
* **C.** Mainframe to Cloud
* **D.** **Mainframe to Client-Server** ✅

> **Score:** 1 / 1 point
> **Feedback:** Correct! The client-server model allowed many users (clients) to connect to a central database (server), which was a more cost-effective and accessible solution than mainframes.
> **Explainer:** In the mainframe era, computing power and data were locked inside a single expensive, centralized machine accessible only through specialized terminals. Shifting to the **client-server model** separated the database (server) from the user interface (personal computer clients), drastically reducing hardware costs and letting everyday business users query data directly.

---

### Question 2

A business stores its data in many separate systems for sales, marketing, and finance. It is very difficult for leaders to create reports that show a complete view of the company's performance. They need one reliable place for all their important data. The development of the data warehouse was a major step in data architecture. What primary business problem did it solve? Select the best answer.

* **A.** Storing very large, unstructured data like videos and social media posts
* **B.** **Combining data from many different systems into one place for reporting and analysis** ✅
* **C.** Processing data in real-time as it was created
* **D.** Giving individual departments their own separate databases

> **Score:** 1 / 1 point
> **Feedback:** Correct! Data warehouses were created to be a single source of truth, integrating data from various operational systems to support business intelligence and reporting.
> **Explainer:** Operational systems (OLTP) are optimized for day-to-day transactions, not cross-department reporting. The **data warehouse** solved the "data silo" problem by consolidating structured data from multiple business units into a unified analytical repository, giving leadership a single source of truth for business intelligence.

---

### Question 3

A data engineering team is building a new analytics platform using a powerful cloud service like Microsoft Fabric. They can load raw data directly into the cloud storage first. Then, they can use the cloud's computing power to clean and prepare the data for analysts. This modern approach is called ELT (Extract, Load, Transform). Why is ELT a better fit for powerful cloud platforms than the traditional ETL (Extract, Transform, Load) method? Select the best answer.

* **A.** ELT is an older, more established method that is more secure than ETL.
* **B.** ELT can only be used for small amounts of data, which makes it simple to manage.
* **C.** ELT requires less storage space for raw data compared to ETL.
* **D.** **ELT uses the powerful and scalable computing of the cloud platform to transform data, which is faster and more flexible.** ✅

> **Score:** 1 / 1 point
> **Feedback:** Correct! ELT leverages the immense power of modern cloud data warehouses to perform transformations after loading, which is highly efficient and scalable.
> **Explainer:** Traditional **ETL** transformed data on a separate, limited staging server *before* loading it because storage and compute were expensive and tightly coupled. Modern cloud platforms separate storage from compute—making it cheaper and faster to **load** raw data first and **transform** it on demand using elastic, parallel cloud processing.

---

### Question 4

A company uses Microsoft Fabric for its data platform. The company's policy is to bring all raw data from different sources into its OneLake storage first. After the data is in OneLake, teams use Fabric's tools to transform it for their specific projects. How does this company's process show that Microsoft Fabric is designed for modern ELT practices? Select the best answer.

* **A.** The process proves that Fabric works best by transforming data on a separate, dedicated server before loading.
* **B.** The process means that Fabric can only connect to Microsoft data sources.
* **C.** **The process shows that Fabric is designed for raw data ingestion followed by powerful in-platform transformation.** ✅
* **D.** The process shows that Fabric requires data to be perfectly clean before it can be loaded.

> **Score:** 1 / 1 point
> **Feedback:** Correct! This workflow, where raw data is loaded first (L) and then transformed (T) using the platform's own tools, is the definition of the modern ELT approach that Fabric uses.
> **Explainer:** By landing raw, unaltered data in **OneLake** first, organizations preserve a complete historical record that multiple teams can reuse for different analytical purposes. Downstream tools within Fabric (such as Notebooks, Dataflows, or SQL endpoints) then perform in-platform transformations without needing external staging servers.

---

### Question 5

A data architect is creating a timeline to explain the history of data platforms to a new team member. They need to present the major stages in the correct historical order. Which option correctly lists the progression of data architecture stages from earliest to most recent? Select the best answer.

* **A.** **Mainframe, Client Server, Data Warehouse, Cloud Platform** ✅
* **B.** Cloud Platform, Data Warehouse, Client Server, Mainframe
* **C.** Client Server, Cloud Platform, Mainframe, Data Warehouse
* **D.** Data Warehouse, Mainframe, Cloud Platform, Client Server

> **Score:** 1 / 1 point
> **Feedback:** Correct! This sequence accurately shows the historical evolution, starting with centralized mainframes and progressing to modern distributed cloud platforms.
> **Explainer:** Data architecture evolved progressively to solve the limitations of each preceding era:
> 1. **Mainframe:** Centralized computing with limited, expensive access.
> 2. **Client-Server:** Distributed access via personal computers connected to shared servers.
> 3. **Data Warehouse:** Consolidated, structured storage designed specifically for cross-department BI and reporting.
> 4. **Cloud Platform:** Elastic, unified systems (like Microsoft Fabric and OneLake) combining massive storage, diverse data formats, and on-demand compute.
> 
> 

---

### Answer Key Summary

| Question | Answer | Concept |
| --- | --- | --- |
| **Q1** | **D** | Mainframe to Client-Server shift |
| **Q2** | **B** | Data warehouse as a single source of truth |
| **Q3** | **D** | Cloud compute scalability in ELT |
| **Q4** | **C** | Raw ingestion into OneLake + in-platform transformation |
| **Q5** | **A** | Historical progression of data platforms |
