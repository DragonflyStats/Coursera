Here are the answers and brief explainers for the **Modern architecture components graded quiz**.

---

### Question 1

A company is upgrading its data systems and wants to know the first step in creating a modern data architecture. Which layer should be established as the foundation? Select the best answer.

* **Correct Answer:** **Storage layer**
* **Explainer:** In a modern data architecture, the storage layer (such as OneLake) is the foundational bedrock that holds all raw and processed data before compute, governance, or analytics layers can operate on it.

### Question 2

A business needs to process large datasets efficiently while minimizing delays. Which architectural component is most responsible for handling intensive data computations? Select the best answer.

* **Correct Answer:** **Compute and processing layer**
* **Explainer:** Compute engines (such as Spark, SQL, or Real-Time Analytics) provide the scalable processing power needed to execute heavy transformations and queries quickly.

### Question 3

A financial firm needs to merge real-time stock market feeds with its historical transaction records for analysis. Which core data platform capability supports this activity? Select the best answer.

* **Correct Answer:** **Data consolidation**
* **Explainer:** Data consolidation brings together diverse sources—such as streaming real-time feeds and historical batch records—into a unified view for analysis.

### Question 4

Within the Sales domain of a company's Microsoft Fabric environment, a new team has been formed to work on a "Q4 Promotions Analysis" project. They need a dedicated, collaborative area to store their datasets, notebooks, and reports. What OneLake organizational component should be created within the Sales domain to provide this collaborative environment for the project team? Select the best answer.

* **Correct Answer:** **A workspace for the project team**
* **Explainer:** Inside a **Domain** (broad business area like Sales), **Workspaces** are the collaborative containers created for specific teams or projects to hold their datasets, notebooks, lakehouses, and reports.

### Question 5

A merged company wants its sales, marketing, and supply chain systems to work smoothly together, removing data silos. What is a key benefit of an integrated data architecture? Select the best answer.

* **Correct Answer:** **It enables business functions to access shared and consistent data to support unified operations.**
* **Explainer:** Integrated architectures eliminate silos by giving every department access to the same trusted, consistent data source, aligning cross-functional decisions.

### Question 6

A logistics firm must combine shipping data from external partners, process these records, and provide managers with summary reports. Which components of a unified architecture enable this workflow from intake to final report? Select all that apply.

* **Correct Answers:**
* **Integration layer**
* **Analytics layer**
* **Compute layer**
* **Metadata layer**


* **Explainer:** All four components work together in an end-to-end flow: the **integration layer** ingests partner data, the **compute layer** processes it, the **analytics layer** delivers summary reports, and the **metadata layer** catalogs and governs it throughout.

### Question 7

An e-commerce company uses OneLake for data storage. What is OneLake’s main architectural function in this context? Select the best answer.

* **Correct Answer:** **It acts as the foundation layer for unifying and storing business data across services.**
* **Explainer:** OneLake serves as the single, unified storage foundation beneath all Microsoft Fabric workloads, eliminating duplicated data copies across services.

### Question 8

A consulting firm uses Microsoft Fabric to unify data from multiple sources. What advantages does this structure provide? Select all that apply.

* **Correct Answers:**
* **Easier data sharing across business units**
* **Single, centralized data foundation**
* **Better scalability for future growth**


* **Explainer:** Unifying data in Fabric creates a single centralized foundation that makes cross-team sharing straightforward and scales elastically as data volumes grow (rather than isolating data into separate project silos).

### Question 9

A company compares traditional siloed data platforms to Microsoft Fabric’s integrated approach. What is the main difference between them? Select the best answer.

* **Correct Answer:** **Fabric unifies data layers to reduce fragmentation and enable easier cross-team data access.**
* **Explainer:** Unlike fragmented legacy platforms where each tool maintains its own separate storage and security, Fabric unifies storage, compute, and analytics on top of OneLake for seamless collaboration.

### Question 10

A team wants to maintain smooth collaboration between analytics, IT, and compliance groups. Which modern architecture components should be coordinated? Select all that apply.

* **Correct Answers:**
* **Integration layer for combining inputs**
* **Governance layer for policy alignment**
* **Storage layer for shared access**


* **Explainer:** Smooth cross-group collaboration requires aligned **storage** (shared access), **integration** (consistent combined inputs), and **governance** (security and compliance policies). Backup systems are for disaster recovery rather than day-to-day collaboration.

---

### Quick Answer Key Summary

| Q# | Correct Answer(s) |
| --- | --- |
| **1** | Storage layer |
| **2** | Compute and processing layer |
| **3** | Data consolidation |
| **4** | A workspace for the project team |
| **5** | It enables business functions to access shared and consistent data to support unified operations. |
| **6** | Integration layer, Analytics layer, Compute layer, Metadata layer *(all 4)* |
| **7** | It acts as the foundation layer for unifying and storing business data across services. |
| **8** | Easier data sharing across business units; Single, centralized data foundation; Better scalability for future growth |
| **9** | Fabric unifies data layers to reduce fragmentation and enable easier cross-team data access. |
| **10** | Integration layer for combining inputs; Governance layer for policy alignment; Storage layer for shared access |
