# Working with Large Language Models using Azure

[![Program](https://img.shields.io/badge/Program-Microsoft%20Generative%20AI%20Engineering-0078D4?logo=microsoft)](https://www.coursera.org/)
[![Course](https://img.shields.io/badge/Course-3%20of%205-blue)](#course-overview)
[![Status](https://img.shields.io/badge/Status-Completed%20(Nov%2015%2C%202026)-success)](#graded-assessments)
[![Platform](https://img.shields.io/badge/Platform-Microsoft%20Azure-0078D4?logo=microsoftazure)](https://azure.microsoft.com/)

Notes, quizzes, glossaries, and lab work from **Working with Large Language Models using Azure** by Microsoft—**Course 3 of 5** in the *Microsoft Generative AI Engineering Professional Certificate* on Coursera.

---

## Course Overview

| Detail | Info |
| :--- | :--- |
| **Provider** | Microsoft (via Coursera) |
| **Specialization** | Microsoft Generative AI Engineering (Course 3 of 5) |
| **Level** | Intermediate |
| **Commitment** | ~2.5 weeks (8 hours/week) |
| **Completed** | November 15, 2026 |

This course covers building, customizing, and deploying generative AI applications using Large Language Models (LLMs) and Microsoft Azure. Key focus areas include Transformer architecture, prompt engineering, Retrieval-Augmented Generation (RAG), fine-tuning vs. RAG trade-offs, and production MLOps deployment using Azure AI Foundry, Prompt flow, and Azure Monitor.

> **Azure Interface Notice:** Course screencasts and screenshots were last updated in late 2025. As Microsoft updates the Azure AI Foundry interface over time, specific UI navigation steps may vary slightly, though the underlying architectures and workflows remain the same.

---

## Graded Assessments

| Module | Assessment | Score | Status |
| :--- | :--- | :---: | :---: |
| **Module 1** | Graded Quiz: LLM Fundamentals and Prompt Engineering | **100%** | Completed |
| **Module 2** | RAG Pipeline Design, Optimization, and Evaluation Assessment | **100%** | Completed |
| **Module 3** | Customization Strategies and Model Evaluation Assessment | **100%** | Completed |
| **Module 4** | Generative AI Application Development and Deployment Assessment | **90%** | Completed |

---

## Course Modules

### Module 1: Understanding Large Language Models (LLMs)
Explores the foundational architecture powering modern LLMs (like GPT) and core prompt engineering strategies for controlling model behavior.
* **Key Topics:** Self-attention mechanisms, sub-word tokenization, embeddings, positional encoding, autoregressive text completion, system personas, structured outputs, few-shot prompting, chain-of-thought reasoning, and iterative prompt design.
* **Hands-on Lab:** Build and refine a prompt in Azure AI Foundry.
* **Practice Quiz:** LLM architecture (60%) | **Graded Quiz:** 100%

### Module 2: Implementing RAG Pipelines
Focuses on Retrieval-Augmented Generation (RAG) to ground LLMs in external, private, or real-time data sources and reduce hallucinations.
* **Key Topics:** Contextual grounding, data chunking (including sliding window & parent-document retrieval), BM25 vs. vector vs. hybrid search, Azure AI Search, semantic ranking (re-ranking), query rewriting, and multi-query expansion.
* **Hands-on Lab:** Build a basic RAG pipeline in Azure AI Foundry.
* **Practice Quizzes:** RAG fundamentals (80%), Advanced RAG skills evaluation (60%) | **Graded Assessment:** 100%

### Module 3: Fine-Tuning and Customizing LLMs
Covers end-to-end model customization workflows and strategic frameworks for choosing the right adaptation method.
* **Key Topics:** Dataset preparation, fine-tuning job setup and evaluation in Azure AI Foundry, domain integration, and **RAG vs. Fine-Tuning vs. Hybrid** decision frameworks.
* **Hands-on Lab:** Fine-tune and evaluate a model in Azure AI Foundry.
* **Graded Assessment:** 100%

### Module 4: Developing Generative Applications with Azure
Transitions from experimentation to production by building, deploying, and monitoring an end-to-end generative AI application.
* **Key Topics:** Application architecture and user flows, Prompt flow orchestration, Azure AI Foundry deployment, secure REST API endpoints, and MLOps lifecycle monitoring (latency, accuracy, and cost optimization) using Azure Monitor.
* **Hands-on Lab:** Build and Deploy a Generative Application in Azure AI Foundry.
* **Graded Assessment:** 90%

---

## Suggested Repository Structure

```text
.
├── README.md
├── module-1-llm-fundamentals/
│   ├── notes.md
│   └── graded-quiz.md
├── module-2-rag-pipelines/
│   ├── module-2-guide.md
│   ├── glossary.md
│   └── labs/
├── module-3-fine-tuning/
│   ├── notes.md
│   └── rag-vs-fine-tuning.md
└── module-4-genai-apps-azure/
    ├── notes.md
    └── prompt-flow-deployment/
