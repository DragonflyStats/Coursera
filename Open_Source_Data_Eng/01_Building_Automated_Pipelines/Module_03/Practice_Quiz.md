Here are the answers and brief explainers for the **Module 3 Practice Quiz: Modular Pipeline Design Fundamentals Assessment**.

### Question 1

**Which architectural approach would best address frequent failures caused by a single 2,000-line monolithic Python script?**

* **Correct Answer:** **Split the monolithic script into modular components with clear separation between ingestion, cleansing, transformation, and loading stages**
* **Explainer:** Decomposing a monolith into independent stages isolates changes so modifying parsing logic in the ingestion step doesn't break transformation or loading downstream.

---

### Question 2

**When designing component interfaces for a modular data pipeline, which principles enable effective separation of concerns? (Select all that apply)**

* **Correct Answers:**
* **Components should be testable in isolation without requiring other pipeline components**
* **Components should have standardized input/output data contracts that remain stable across versions**
* **Error handling should be localized within each component**


* **Explainer:** Modular components communicate through stable contracts, manage their own errors, and can be unit-tested independently. They do **not** need to share the same programming language, and they should **never** reach into each other's internal implementation details.

---

### Question 3

**Which integration approach best leverages Spark, dbt, and Airflow when adding real-time customer segmentation updates?**

* **Correct Answer:** **Use Spark for real-time stream processing, keep dbt for batch business logic, and extend Airflow to coordinate both**
* **Explainer:** Each tool stays in its strength zone: **Spark** handles high-throughput streaming/large-scale processing, **dbt** manages SQL-based batch business logic, and **Airflow** orchestrates and coordinates the overall workflow.

---

### Question 4

**In modular pipeline architecture, what term describes the principle that ensures each component focuses on one specific aspect of data processing without overlapping responsibilities?**

* **Correct Answer:** `separation of concerns`
* **Explainer:** **Separation of concerns** (entered in lowercase with no punctuation) is the core design principle that divides a pipeline into distinct sections, each responsible for a single well-defined task.

---

### Question 5

**Which interface design best demonstrates modular pipeline principles for ingesting from REST APIs, databases, and file systems?**

* **Correct Answer:** **Define a single public `ingest(source_config)` interface that normalizes all inputs into a standardized schema, implements source-specific adapters internally, and returns consistent error objects on failure**
* **Explainer:** Hiding source-specific adapters behind one standardized public interface and consistent output/error contract shields downstream stages from upstream differences.

---

### Answer Key Summary

| Q# | Correct Answer(s) |
| --- | --- |
| **1** | Split the monolithic script into modular components with clear separation between ingestion, cleansing, transformation, and loading stages |
| **2** | Components should be testable in isolation without requiring other pipeline components; Components should have standardized input/output data contracts that remain stable across versions; Error handling should be localized within each component |
| **3** | Use Spark for real-time stream processing, keep dbt for batch business logic, and extend Airflow to coordinate both |
| **4** | `separation of concerns` |
| **5** | Define a single public `ingest(source_config)` interface that normalizes all inputs into a standardized schema, implements source-specific adapters internally, and returns consistent error objects on failure |
