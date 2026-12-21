### Module 1: Introduction to MLOps and Model Lifecycle Management

**Course:** *MLOps and Responsible AI Practices* (Course 5 of 5 — *Microsoft Generative AI Engineering* Professional Certificate)

**Level:** Intermediate

**Graded Assessment:** *Graded Quiz: Module 1 Evaluation* — **100%** (Passed; 16.66% of total course grade)

**Remaining Optional Content:** 10 min of videos | 55 min of readings

> **Azure Interface Notice:** Screencast videos and screenshots were last updated in late 2025. Microsoft may have updated the Azure interface since then; follow the most up-to-date interface in your environment, as the underlying concepts and learning objectives remain the same.

---

#### Module Objective

Module 1 bridges the gap between ad-hoc, notebook-based data science experiments and reliable, production-ready AI engineering. It introduces the core principles of **MLOps (Machine Learning Operations)**—specifically automation, reproducibility, versioning, and traceability—and guides learners through managing the **end-to-end AI model lifecycle** using **Azure Machine Learning (Azure ML)** and **MLflow**. By the end of the module, learners move from manual file handoffs to structured, strategic model lifecycle management aligned with business goals.

---

#### Course & Certification Orientation

The module opens by situating MLOps within the broader Microsoft Generative AI Engineering track and clarifying recommended prerequisites:

* **Introduction to Microsoft GenAI Engineering Certification** *(Video • 3 min)* — Outlines how this capstone course ties together the 5-course Microsoft Generative AI Engineering specialization.
* **Introduction to MLOps in Azure AI Engineering** *(Video • 3 min)* — Frames why operational discipline matters when taking generative and traditional AI models into production on Azure.
* **Course Syllabus and Recommended Background** *(Reading • 5 min)* — Details the 4-module arc, grading structure, and prerequisite familiarity with Azure ML and Python.

---

#### Part 1: Core Principles of MLOps & the Azure Toolkit

The first instructional block defines MLOps and demonstrates how teams eliminate manual bottlenecks, environment drift, and "it works on my machine" failures:

* **What is MLOps?** *(Video • 7 min)* — Explains how MLOps adapts DevOps practices to machine learning by unifying data science, engineering, and IT operations through shared, automated pipelines with end-to-end visibility and ownership.
* **Principles of MLOps and the Azure Toolkit** *(Reading • 10 min)* — Breaks down the foundational pillars of MLOps:
* **Version Control & Lineage:** Tracking training code, data snapshots, and model artifacts together—rather than storing files on shared drives—to maintain complete regulatory audit trails.
* **Environment Reproducibility:** Defining exact library dependencies and versions (e.g., in a managed Conda YAML or container environment) so training and inference behave identically across local notebooks and cloud compute.
* **Automation & Quality Gates:** Replacing error-prone manual deployments with automated pipelines, standardized container images, and pre-registration validation checks (e.g., verifying accuracy exceeds a threshold before registering a model).


* **A Guided Tour of the MLOps Toolkit in Azure ML** *(Video • 5 min)* — Walks through Azure ML workspaces, compute targets, environments, pipelines, and MLflow integration.
* **Hands-On & Review:** *Setting up MLOps in Azure ML* *(Practice Assignment • 30 min)*, *MLOps Key Takeaways* *(Reading • 10 min)*, and *Knowledge Check: MLOps Basics* *(Practice Assignment • 10 min)*.

---

#### Part 2: Managing the End-to-End AI Model Lifecycle

The second half translates MLOps principles into concrete workflow stages—from gathering business requirements through registering, versioning, deploying, monitoring, and retraining models in Azure ML:

* **The Importance of Gathering Requirements** *(Video • 3 min)* — Emphasizes translating primary business KPIs (such as customer retention) into target technical evaluation metrics *collaboratively* with stakeholders before model development begins.
* **A Practical Guide to the Model Lifecycle in Azure** *(Reading • 10 min)* & **Visualizing the End-to-End Model Lifecycle** *(Video • 8 min)* — Traces the sequential lifecycle stages:
1. **Data Preparation & Versioning:** Cleaning, imputing, and scaling data, then splitting datasets for training and validation and registering versioned data assets for lineage.
2. **Model Training & Experiment Tracking:** Running reproducible scripts with fixed random seeds, pinned software environments, and MLflow tracking.
3. **Model Registration & Versioning:** Storing trained artifacts in the **Azure ML Model Registry** using the Azure ML SDK v2 (`ml_client.models.create_or_update(Model(name=..., path=...))`). Omitting the `version` parameter automatically increments the version number on each run.
4. **Metadata Management (`properties` vs. `tags`):** Attaching structured, immutable lineage data (like training dataset paths and evaluation metrics) via `properties`, and using mutable key-value `tags` (e.g., `domain: customer_analytics`, `status: production`, `validation_status: passed`) for filtering, dashboards, QA approval workflows, and Git commit traceability.
5. **Containerization & Deployment:** Packaging models and dependencies into portable Docker containers (solving language gaps between Python data scientists and IT operations) and deploying to serving environments like **Azure Kubernetes Service (AKS)** or Azure ML Managed Online Endpoints—with support for traffic splitting (A/B testing) and rollbacks.
6. **Monitoring & Retraining:** Logging live prediction requests and responses to detect **model drift** and trigger automated retraining when accuracy degrades in production.


* **Hands-On & Review:** *Manually Managing a Model in the Azure ML Model Registry* *(Practice Assignment • 30 min)*, *AI Model Lifecycle Management Highlights* *(Reading • 10 min)*, *Manually Registering and Versioning a Model* *(Practice Assignment • 40 min)*, and *Knowledge Check: Lifecycle Management Skills* *(Practice Assignment • 10 min)*.

---

#### Part 3: Business-Driven Lifecycle Decisions & Synthesis

The module closes by connecting technical workflows back to organizational strategy and governance:

* **Making Business-Driven Lifecycle Decisions** *(Reading • 10 min)* & **Beyond the Workflow: Making Smart Lifecycle Decisions** *(Dialogue • 15 min)* — Explores how to balance speed, compliance, rollback readiness, and business impact when deciding whether to promote, retrain, or retire a model.
* **Graded Quiz: Module 1 Evaluation** *(Graded • 100%)* — Tests end-to-end mastery of MLOps audit trails, automated quality gates (Continuous Delivery), Azure ML SDK v2 registration (`Model`, `properties`, `tags`), environment reproducibility, containerization, and lifecycle progression.
* **Module 1 Summary: From Manual Workflows to Strategic Management** *(Video • 2 min)* — Wraps up the transition from ad-hoc experimentation to repeatable, governed lifecycle management, setting the stage for **Module 2: Version Control and CI/CD Pipelines**.
