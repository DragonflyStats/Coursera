### Module 2: Version Control and CI/CD Pipelines

**Course:** *MLOps and Responsible AI Practices* (Course 5 of 5 — *Microsoft Generative AI Engineering* Professional Certificate)

**Level:** Intermediate

**Graded Assessment:** *Module 2 evaluation: Graded Quiz* — **100%** (Passed; 16.66% of total course grade)

**Remaining Optional Content:** 25 min of videos | 55 min of readings

> **Azure Interface Notice:** Screencast videos and screenshots were last updated in late 2025. Microsoft may have updated the Azure interface since then; follow the most up-to-date interface in your environment, as the underlying concepts and learning objectives remain the same.

---

#### Module Objective

Module 2 transitions from the manual lifecycle workflows of Module 1 to fully automated AI development and delivery. Learners establish a solid foundation in **version control with Git** inside **Azure Repos** (and GitHub), then design and implement an **end-to-end Continuous Integration/Continuous Deployment (CI/CD) pipeline in Azure** that automatically validates, trains, registers, and deploys machine learning models. By the end of the module, learners turn fragile, manual handoffs into a repeatable, production-grade automated system.

---

#### Part 1: Version Control with Git, Azure Repos & GitHub

The first half of the module establishes how teams collaborate safely on code, environments, and model configurations while maintaining strict auditability:

* **Module 2 introduction: From code commits to automated deployments** *(Video • 2 min)* — Frames why automated pipelines depend on disciplined source control as the single source of truth.
* **Importance of version control in AI** *(Video • 5 min)* — Explains how version control tracks not just application code, but also training scripts, hyperparameters, and environment definitions so results can be reproduced and audited.
* **Implementing version control with Azure Repos** *(Reading • 15 min)* — Walks through core Git workflows in Azure Repos:
* **Branching & Parallel Development:** Using feature branches so multiple developers can build data preprocessing modules or model architectures concurrently without conflicting with `main`.
* **Pull Request Workflow:** Committing changes locally, pushing the feature branch to the remote repository, and opening a pull request (PR) for code review before merging.


* **Connecting Azure Repos and Azure ML: A step-by-step guide** *(Video • 7 min)* — Demonstrates authenticating and linking repositories to Azure Machine Learning workspaces (e.g., via Azure DevOps **service connections** backed by a **service principal**) so every registered model version links directly back to the exact Git commit hash that produced it.
* **Version control strategies** *(Reading • 10 min)* — Covers branching strategies, environment/parameter versioning (`conda.yml`, `requirements.txt`), and maintaining traceable lineage between code commits and registered model artifacts.
* **Hands-On & Review:** *Implementing version control with GitHub and Azure ML* *(Practice Assignment • 1h)* and *Version control proficiency: Practice Quiz* *(Practice Assignment • 30 min)* — Reinforces GitHub-to-Azure ML integration, including triggering **GitHub Actions** workflows automatically on pull requests.

---

#### Part 2: Designing and Implementing CI/CD Pipelines in Azure

The second half covers automating the build, test, package, and release lifecycle through CI/CD pipelines:

* **Designing and implementing CI/CD pipelines** *(Reading • 10 min)* & **CI/CD workflows in Azure** *(Video • 7 min)* — Breaks down how DevOps CI/CD stages map to machine learning:
* **Continuous Integration (CI):** Automatically triggers on pushes or pull requests to run unit tests, code quality checks, and validation—ensuring new changes integrate cleanly with the codebase. It also handles training, versioning, and packaging a **build artifact** (containing the model file, scoring script, and environment definition).
* **Continuous Delivery / Deployment (CD):** Decouples producing a candidate model artifact from releasing it to live users. Automating releases establishes a standardized, repeatable process that eliminates environment drift and reduces deployment downtime.
* **Safe Rollout Strategies:** Introduces controlled release patterns such as **canary releases** (routing a small fraction of live traffic—e.g., 2%—to a new model version to validate real-world impact before a full rollout).


* **CI/CD techniques** *(Reading • 10 min)* — Covers pipeline triggers, artifact handoffs between build and release stages, and separating CI (Model Registration) from CD (Deployment) to enable controlled releases and safe rollbacks.


* **Hands-On & Review:** *Implementing an end-to-end CI/CD pipeline for AI models* *(Practice Assignment • 1h)* and *CI/CD workflow understanding: Practice Quiz* *(Practice Assignment • 30 min)*.

---

#### Part 3: Quality Gatekeeping & Production-Grade Architecture

The module concludes by elevating CI/CD pipelines from simple task runners into automated governance mechanisms:

* **Your CI/CD pipeline as a quality gatekeeper** *(Dialogue • 15 min)* — Explores how automated gates (and optional manual approval steps) prevent broken, unvalidated, or non-compliant models from reaching production endpoints.
* **Case study: Anatomy of a production-grade AI pipeline** *(Reading • 10 min)* — Ties together source control, automated testing, build artifacts, service connections, and staged rollouts in a real-world Azure architecture.
* **Module 2 evaluation: Graded Quiz** *(Graded • 100%)* — Tests mastery of Git branching, pull requests in Azure Repos, environment/parameter versioning, Git-to-Azure ML commit traceability, service principals in Azure DevOps, GitHub Actions, CI validation, build artifacts, canary deployments, and automated release benefits.
* **Module 2 summary: From automated deployment to production reality** *(Video • 2 min)* — Bridges automated deployment into the post-deployment operational phase covered in **Module 3: Monitoring, Logging, and Cost Optimization**.
