## Module 4 Overview: OneLake Foundations

While Modules 1 through 3 introduced the evolution of modern data architecture, Microsoft Fabric as a unified platform, and the core building blocks of storage, compute, integration, and governance, **Module 4** transitions you from conceptual architecture into hands-on mastery of Fabric’s storage centerpiece: **OneLake**. Across **26 learning items**, this module teaches you how OneLake operates under the hood, how to establish clean organizational hierarchies using domains and workspaces, how to work with multiple data formats inside a unified environment, and how to configure OneLake environments according to enterprise best practices.

By the end of Module 4, you are prepared to stand up a governed, scalable, and modular OneLake storage layer that serves as the single foundation for all downstream Fabric workloads—setting the stage directly for the virtualization and capstone architecture patterns in Module 5.

---

## Core Themes & Technical Concepts

### 1. OneLake’s Underlying Architecture

OneLake is designed as the "OneDrive for data"—a single, unified, logical data lake automatically provisioned for every Microsoft Fabric tenant. Rather than spinning up separate storage accounts for every team, project, or analytics engine, OneLake eliminates data silos by storing all organizational data in one shared SaaS storage layer built on Azure Data Lake Storage (ADLS) Gen2.

* **Single Copy of Data:** Every Fabric workload (Lakehouses, Data Warehouses, Dataflows, Spark Notebooks, Real-Time Analytics, and Power BI semantic models) reads and writes directly to OneLake without duplicating files across services.
* **Built-In SaaS Management:** Infrastructure concerns like provisioning, scaling, and basic high availability are managed automatically by Fabric, allowing engineers and architects to focus on data modeling and governance rather than storage account administration.

### 2. Setting Up & Organizing Workspaces and Hierarchies

A unified data lake only stays usable at enterprise scale if it is structured intentionally. Module 4 builds on the hierarchy introduced earlier in the course and focuses on practical setup and best-practice organization:

* **Domains:** The highest level of organizational grouping, aligned to broad business units or functional areas (such as Finance, Sales, Supply Chain, or Agronomy). Domains allow organizations to delegate governance and tenant settings to domain admins so large enterprises can operate with decentralized ownership.
* **Workspaces:** Logical subdivisions inside domains dedicated to specific teams, departments, or projects (for example, a "Q4 Promotions Analysis" workspace inside the Sales domain). Workspaces act as the primary collaboration and security boundaries for datasets, lakehouses, warehouses, notebooks, and reports.
* **Items & Folder Structures:** Individual data assets inside workspaces—including both structured tables and unstructured files—organized further with clear folder conventions and tags to maximize discoverability, lifecycle management, and ease of onboarding.

### 3. Working with Multiple Data Formats

Modern enterprises handle everything from clean relational tables to raw sensor logs and vendor documents. Module 4 gives you practical experience managing diverse data types inside one unified framework:

* **Open, Columnar Formats (Delta Lake & Parquet):** Delta Parquet serves as the native, standardized table format across Microsoft Fabric. Storing transactional and analytical records in Delta/Parquet provides ACID transaction guarantees, compression, schema enforcement, time-travel versioning, and fast analytical query performance across engines (Spark, SQL, and Power BI Direct Lake).
* **Structured, Semi-Structured, and Unstructured Coexistence:** Alongside Delta tables, OneLake supports raw CSVs, nested JSON payloads, log files, and unstructured documents—removing rigid upfront schema bottlenecks while keeping everything governed in one place.

### 4. Security, Access Controls & Best Practices

Because OneLake centralizes data across the entire organization, establishing clear boundaries from day one is critical:

* **Workspace- & Item-Level Permissions:** Applying least-privilege access controls ensures sensitive assets (such as financial reports, vendor payments, or profit margins) remain strictly restricted to authorized teams while shared operational datasets stay accessible to analysts and engineers.
* **Modular Foundation Design:** Structuring workspaces, naming conventions, and format standards cleanly ensures that future teams can plug in new pipelines, reports, or virtualization shortcuts without re-architecting the underlying storage layer.

---

## Graded Assessment

* **OneLake foundations mastery graded quiz:** Evaluates your understanding of OneLake's underlying architecture, workspace and domain hierarchy setup, multi-format data management (especially Delta and Parquet), and best-practice configuration for modular data architectures.

---

### Role in the Full Course Journey

Module 4 serves as the direct foundation for the final module of Course 1:

* **Modules 1–3:** *Architecture Theory & Core Components* (evolution, unified platform, storage/compute/governance layers)
* **Module 4:** *OneLake Foundations* (setting up, organizing, and managing OneLake as the central storage layer)
* **Module 5:** *Architecture Patterns & Virtualization* (extending your OneLake foundation with zero-copy shortcuts, modular design principles, workload pattern selection, and the capstone blueprint project)
