## Module 04

**Module 4: OneLake Foundations** covers establishing OneLake as the central unified storage layer for Microsoft Fabric workloads through proper workspace management, enterprise hierarchies, and multi-format data handling.

### 1. OneLake Architecture & Conceptual Design

* **Unified Data Foundation:** Examines OneLake's underlying architecture as a single, tenant-wide logical data lake built on Azure Data Lake Storage (ADLS) Gen2 that automatically provisions for every Microsoft Fabric tenant.
* **Architectural Documentation & Templates:** Covers navigating OneLake architecture documentation, using architectural templates, and designing conceptual diagrams to model unified storage environments.

### 2. Workspace Strategy & Management

* **Workspace Planning:** Explores how Fabric workspaces act as logical containers and collaborative boundaries within OneLake, governing access control, capacity assignment, and item organization.
* **Setup & Best Practices:** Walks through creating, configuring, and managing OneLake workspaces according to enterprise governance and operational best practices.

### 3. Enterprise Organizational Hierarchies

* **Hierarchy for Scale:** Examines how OneLake structures data across domains, workspaces, lakehouses, and folders (`Tables` vs. `Files` directories) to support large-scale enterprise operations.
* **Organizational Structure Design:** Applies hierarchical design principles to align OneLake environments with business units, data domains, and medallion architecture layers (Bronze, Silver, Gold).

### 4. Multi-Format Data Support & Transformation

* **Format Flexibility:** Explores OneLake's native support for open table and file formats—centered on **Delta Parquet** as the unified tabular standard alongside CSV, JSON, Parquet, and unstructured files.
* **Import & Format Conversion:** Demonstrates importing multi-format datasets into OneLake and converting raw files into optimized Delta tables so all Fabric compute engines can query the same underlying data without duplication.
