# Module 2: Implementing RAG Pipelines

**Course:** *Working with Large Language Models using Azure* (Course 3 of 5 — *Microsoft Generative AI Engineering* Professional Certificate)

**Remaining Optional Content:** All videos completed | 55 min of readings

**Graded Assessment Status:** Completed — **100%** (All graded assessments completed)

**Module Objective:** Ground Large Language Models in external, private, or real-time data sources to produce accurate, contextually relevant, and hallucination-free responses by building, optimizing, and scaling Retrieval-Augmented Generation (RAG) pipelines with Azure AI Search and Azure AI Foundry.

---

> **Important Notice on the Azure Interface**
> Screencast videos and screenshots were last updated in late 2025. Please be aware that Microsoft may have updated the Azure interface since then. If the steps shown in the course materials look different from your current Azure environment, follow the most up-to-date interface, as the underlying concepts and learning objectives remain the same.

---

## Part 1: Foundations of Grounding & Basic RAG Architecture

The first half of Module 2 introduces *why* RAG is essential—addressing hallucinations and the static knowledge cutoff of base LLMs—and walks through constructing an end-to-end basic RAG pipeline using **Azure AI Search** and **Azure AI Foundry**.

### Core Concepts Covered

* **Contextual Grounding:** Connecting an LLM to external, proprietary, or real-time enterprise data sources so the model retrieves verified facts at query time and injects them directly into the prompt context. This keeps answers accurate, up to date, and traceable to source documents.
* **Standard RAG Pipeline Flow:**
1. **Data Ingestion & Chunking:** Splitting large unstructured documents into smaller, manageable segments so they fit cleanly within retrieval and model context limits.
2. **Embedding & Indexing:** Converting chunks into high-dimensional vector embeddings and storing them in a vector index (via **Azure AI Search**).
3. **Query & Retrieval:** Searching the index against the user's prompt to pull back the most relevant text chunks.
4. **Augmented Generation:** Combining the retrieved context with the original prompt and passing both to the LLM to generate a grounded final response.


* **Data Sources & Azure AI Search:** Configuring Azure AI Search to ingest enterprise files and leveraging Azure Marketplace tools to index unstructured content for fast retrieval.
* **Basic Retrieval Techniques:** Comparing exact keyword-based search (**BM25**), dense **vector similarity search** (semantic meaning matching), and **hybrid search** (combining keyword precision with semantic recall).

### Learning Content & Activities

* **Introduction to RAG: Grounding AI with data** *(Video • 4 min)* — Explains why base LLMs hallucinate or miss private domain knowledge, introducing grounding as the core solution.
* **RAG pipelines explained** *(Video • 5 min)* — Breaks down the standard RAG lifecycle from ingestion and chunking through vector search and response generation.
* **Understanding RAG frameworks** *(Reading • 15 min)* — Reviews common orchestration frameworks and design patterns connecting vector databases, search indices, and LLMs.
* **Data sources for RAG: Azure AI Search and the Marketplace** *(Video • 5 min)* — Demonstrates connecting enterprise data sources to Azure AI Search and using Azure Marketplace options to index unstructured data.
* **Exploring RAG pipelines** *(Practice Assignment • Started • Grade: --)* — Hands-on exploration of an existing RAG workflow in the Azure AI environment.
* **Introduction to RAG techniques** *(Reading • 10 min)* — Introduces foundational retrieval methods including BM25 keyword search, vector search, and hybrid approaches.
* **Basic RAG pipeline setup** *(Practice Assignment • Started • Grade: --)* — Guided setup connecting an Azure AI Search index to an Azure OpenAI deployment.
* **Build a basic RAG pipeline in Azure AI Foundry** *(Lab • 1 hour)* — Practical hands-on lab building and testing an end-to-end basic RAG pipeline inside Azure AI Foundry.
* **Reviewing your first RAG pipeline** *(Reading • 10 min)* — Evaluates retrieval relevance, context efficiency, and answer quality from the initial pipeline.
* **RAG fundamentals: Practice Quiz** *(Practice Assignment • Submitted • Grade: **80%**)* — Knowledge check reinforcing grounding principles, indexing, and basic pipeline architecture.

---

## Part 2: Advanced RAG Optimization, Scaling & Evaluation

The second half of Module 2 moves from a functional prototype to a production-ready RAG system. It focuses on improving retrieval precision, overcoming context-window constraints, tuning Azure AI Search configurations, and scaling securely in enterprise environments.

### Core Concepts Covered

* **Advanced Chunking Strategies:** Moving beyond fixed-size splits to techniques like **sliding window chunking** (overlapping consecutive chunks to preserve context across boundaries) and **parent-document retrieval** (indexing smaller child chunks for sharp vector matching while feeding the larger surrounding parent section to the LLM).
* **Query Transformation:** Improving weak or ambiguous user prompts before retrieval using **query rewriting** (cleaning up/disambiguating the query) and **multi-query expansion** (generating multiple phrasing variations to capture a broader set of relevant documents).
* **Semantic Ranking (Re-ranking):** Applying a secondary deep-learning scoring pass over the top retrieved candidates in Azure AI Search to re-order results by true semantic relevance—often paired with **hybrid search** and dynamic metadata filtering.
* **Optimization & Failure Analysis:** Debugging common RAG failures (missed retrieval, irrelevant chunks, context overflow, and lingering hallucinations) while balancing latency, token cost, and accuracy.
* **Scaling & Enterprise Readiness:** Architectural considerations for operating RAG at scale, including index management, multi-tenant security, and cost efficiency.

### Learning Content & Activities

* **Advanced RAG pipeline techniques** *(Reading • 15 min)* — Deep dive into sliding window chunking, parent-document retrieval, query rewriting, and multi-query expansion.
* **Advanced RAG configurations** *(Video • 4 min)* — Walks through enabling semantic ranking, tuning hybrid search scoring, and applying metadata filters in Azure AI Search.
* **Optimizing RAG implementations** *(Practice Assignment • 1 hour • Grade: --)* — Hands-on optimization exercise adjusting chunk sizes, semantic re-ranking, and accuracy-versus-latency trade-offs.
* **Effective RAG optimization strategies** *(Reading • 10 min)* — Best practices for diagnosing retrieval errors, managing context length limits, and minimizing hallucinations.
* **Advanced RAG skills evaluation: Practice Quiz** *(Practice Assignment • Submitted • Grade: **60%**)* — Practice check testing advanced optimization and troubleshooting scenarios.
* **Integrating and scaling RAG** *(Dialogue • 15 min)* — Expert discussion on operationalizing RAG pipelines, scaling vector indices, securing enterprise data, and controlling costs.
* **Case study: Implementing advanced RAG in a corporate setting** *(Reading • 10 min)* — Real-world examination of deploying a secure, multi-tenant RAG architecture on Azure for large concurrent user bases.
* **End-to-End RAG Pipelines: From Setup to Optimization** *(Video • 2 min)* — Summary wrap-up reviewing the complete progression from basic setup to semantic optimization.

---

## Required Assessment

* **RAG Pipeline Design, Optimization, and Evaluation Assessment**
*Type:* Graded Assignment • *Duration:* 30 min
*Status:* Completed — **100%**
*Overview:* Evaluates mastery of designing, configuring, optimizing, and evaluating Retrieval-Augmented Generation pipelines in Azure, covering data grounding, chunking strategies, hybrid/vector search, semantic ranking, and enterprise scaling.
