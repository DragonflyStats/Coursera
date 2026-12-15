## Module 05

**Module 5: OneLake Architecture Patterns and Virtualization Techniques** focuses on extending OneLake across external data platforms through data virtualization, designing modular low-latency architectures, and selecting optimal Microsoft Fabric architectural patterns for specific business scenarios.

### 1. Data Virtualization & OneLake Shortcuts

* **Breaking Down Data Silos:** Introduces data virtualization in OneLake, allowing workloads to access and query data across domains and external clouds without physically copying or moving files.
* **Creating OneLake Shortcuts:** Covers implementing shortcuts to link external storage systems—such as Azure Data Lake Storage (ADLS) Gen2, Amazon S3, Google Cloud Storage, and Dataverse—directly into Fabric lakehouses and warehouses as unified virtual folders.

### 2. End-to-End Virtualization Implementation

* **Virtualization Setup:** Walks through configuring authentication, permissions, and path mappings for external data source integrations.
* **Troubleshooting & Best Practices:** Addresses common virtualization challenges—including latency optimization, caching behavior, cross-region data access, and security governance across linked sources.

### 3. Modular Architecture Design

* **Modular Principles:** Examines how decoupling storage, ingestion, transformation, and consumption layers creates reusable, scalable data products that adapt easily to changing business needs.
* **Architecture Design Process:** Guides learners through designing low-latency modular architectures that balance centralized governance with domain-level autonomy.

### 4. Fabric Data Warehouse & Pattern Selection

* **Fabric Data Warehouse Overview:** Introduces the role of the dedicated T-SQL Data Warehouse within Microsoft Fabric alongside Lakehouse workloads.
* **Pattern Selection Framework:** Establishes decision criteria for evaluating business requirements and choosing between Lakehouse, Data Warehouse, Hybrid, and Virtualized patterns—culminating in a capstone **Modern Data Architecture Blueprint** project.
