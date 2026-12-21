# Module 3: Fine-Tuning and Customizing LLMs

**Course:** *Working with Large Language Models using Azure* (Course 3 of 5 — *Microsoft Generative AI Engineering* Professional Certificate)

**Remaining Optional Content:** 7 min of videos | 1h 10m of readings

**Graded Assessment Status:** Completed — **100%** (All graded assessments completed)

**Module Objective:** Master the end-to-end workflow for fine-tuning and customizing Large Language Models (LLMs) in Azure AI Foundry—from preparing high-quality datasets and launching training jobs to evaluating customized models—and apply a strategic decision framework to choose between **fine-tuning**, **RAG**, or a **hybrid** approach for domain-specific AI solutions.

---

> **Important Notice on the Azure Interface**
> Screencast videos and screenshots were last updated in late 2025. Please be aware that Microsoft may have updated the Azure interface since then. If the steps shown in the course materials look different from your current Azure environment, follow the most up-to-date interface, as the underlying concepts and learning objectives remain the same.

---

## Part 1: Fine-Tuning Foundations & Workflow in Azure

The first half of Module 3 explores *why* and *how* to fine-tune a pre-trained LLM when prompt engineering alone is insufficient for specialized behavior, tone, style, or output formatting. It walks through the complete operational workflow in Azure AI Foundry, from dataset preparation to training job execution and baseline model evaluation.

### Core Concepts Covered

* **The Art of Fine-Tuning:** Adjusting a pre-trained model's internal weights using a curated, domain-specific dataset to specialize its behavior, tone, vocabulary, or task adherence—distinct from in-context prompting or external knowledge retrieval.
* **Fine-Tuning Techniques:** Exploring common adaptation methods and when each is appropriate based on compute budget, data volume, and task complexity.
* **Azure Fine-Tuning Workflow:** Navigating Azure's fine-tuning interface to upload and validate formatted training datasets, select base models, configure training jobs, monitor runs, and deploy custom model endpoints.
* **Dataset Quality & Preparation:** Preparing clean, representative, high-quality training examples so the fine-tuned model learns consistent patterns rather than noise or bias.
* **Initial Custom Model Evaluation:** Measuring how a newly fine-tuned model performs compared to the base model across accuracy, adherence, and task-specific behavior.

### Learning Content & Activities

* **The art of fine-tuning** *(Video • 5 min)* — Introduces fine-tuning as a core customization lever for tailoring LLM behavior, style, and specialized knowledge.
* **Fine-tuning techniques** *(Reading • 10 min)* — Surveys key fine-tuning approaches and core mechanics behind adapting pre-trained language models.
* **A guided tour of Azure's fine-tuning interface** *(Video • 4 min)* — Walks through navigating the fine-tuning workflow and configuration options inside Azure.
* **Fine-tuning practice** *(Practice Assignment • 30 min • Grade: --)* — Hands-on practice applying foundational fine-tuning steps.
* **Learnings from fine-tuning LLMs** *(Reading • 10 min)* — Distills practical lessons, common pitfalls, and best practices from real-world fine-tuning projects.
* **Customized LLM implementation** *(Practice Assignment • 35 min • Grade: --)* — Guided activity walking through implementing a customized LLM solution.
* **Evaluating your custom fine-tuned model** *(Reading • 10 min)* — Covers how to systematically assess output quality and performance after training completes.
* **Fine-tuning comprehension: Practice Quiz** *(Practice Assignment • 30 min • Grade: --)* — Knowledge check reinforcing fine-tuning concepts, dataset preparation, and evaluation fundamentals.

---

## Part 2: Domain Integration, Evaluation Frameworks & Strategic Decision-Making

The second half of Module 3 elevates from individual fine-tuning jobs to enterprise-level architecture decisions. You build and evaluate a domain-specific model directly inside **Azure AI Foundry** and learn how to weigh **Fine-Tuning vs. RAG vs. Hybrid** strategies for real-world business problems.

### Core Concepts Covered

* **Strategies for Domain Integration:** Incorporating deep industry or organizational expertise into an LLM application without sacrificing reliability or maintainability.
* **Custom Model Evaluation Frameworks:** Establishing structured evaluation criteria to verify that a customized model improves on the baseline across relevance, consistency, domain accuracy, and operational viability.
* **RAG vs. Fine-Tuning Decision Framework:** Evaluating the core trade-offs between:
* **RAG (Retrieval-Augmented Generation):** Best for grounding models in frequently changing, private, or verifiable external facts with clear source citations.
* **Fine-Tuning:** Best for adapting model *style, tone, structure, vocabulary, or specialized task behavior* when static patterns are needed consistently.
* **Hybrid Approaches:** Combining fine-tuning (for behavior/format mastery) with RAG (for up-to-date, grounded factual knowledge) to achieve the strongest domain-specific performance.



### Learning Content & Activities

* **Strategies for domain integration** *(Reading • 10 min)* — Examines architectural approaches for embedding domain-specific knowledge into generative AI solutions.
* **A framework for evaluating custom models** *(Reading • 10 min)* — Presents a structured evaluation framework for comparing customized models against baselines and business goals.
* **Fine-tune and evaluate a model in Azure AI Foundry** *(Lab • 1 hour)* — Comprehensive hands-on lab walking through fine-tuning and evaluating a custom model end to end in Azure AI Foundry.
* **From customization to application: A domain-specific LLM lab** *(Practice Assignment • 1 hour • Grade: --)* — Applied lab translating a customized model into a working domain-specific application.
* **Integrating domain expertise into your application** *(Video • 5 min)* — Demonstrates practical patterns for weaving specialized domain behavior into user-facing apps.
* **Analyzing domain specific LLMs** *(Reading • 10 min)* — Analyzes strengths, limitations, and performance characteristics of domain-adapted language models.
* **Real world use assessment: Practice Quiz** *(Practice Assignment • 30 min • Grade: --)* — Practice assessment testing applied customization and evaluation scenarios.
* **Customizing for impact** *(Dialogue • 15 min)* — Interactive discussion exploring high-impact customization choices and real-world trade-offs.
* **RAG vs. fine-tuning: A strategic decision framework** *(Reading • 10 min)* — Side-by-side framework for selecting RAG, fine-tuning, or a hybrid approach based on data volatility, cost, and behavioral requirements.
* **Mastering Customization: From Fine-Tuning to Strategic Decision-Making** *(Video • 2 min)* — Wrap-up connecting technical fine-tuning execution to strategic architectural decision-making.

---

## Required Assessment

* **Customization Strategies and Model Evaluation Assessment**
*Type:* Graded Assignment
*Status:* Completed — **100%**
*Overview:* Tests mastery of fine-tuning workflows in Azure AI Foundry, dataset preparation, custom model evaluation frameworks, domain integration strategies, and deciding when to apply **RAG**, **fine-tuning**, or **hybrid** architectures.
