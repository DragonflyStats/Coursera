# Module 1: Understanding Large Language Models (LLMs)

**Course:** *Working with Large Language Models using Azure* (Course 3 of 5 — *Microsoft Generative AI Engineering* Professional Certificate)

**Remaining Optional Content:** 7 min of videos | 20 min of readings

**Graded Assessment Status:** Completed — **100%** (Submitted Oct 20, 11:37 PM IST; passing threshold: 80%)

**Module Objective:** Build a foundational understanding of how Large Language Models (LLMs) process text and generate human-like responses using the Transformer architecture, then apply core and advanced prompt engineering strategies to control, align, and optimize model outputs in Azure AI Foundry.

---

> **Important Notice on the Azure Interface**
> Screencast videos and screenshots were last updated in late 2025. Please be aware that Microsoft may have updated the Azure interface since then. If the steps shown in the course materials look different from your current Azure environment, follow the most up-to-date interface, as the underlying concepts and learning objectives remain the same.

---

## Course Introduction

Before diving into LLM mechanics, the course opens with a brief orientation establishing prerequisites, learning paths, and how Microsoft Azure supports end-to-end LLM solutions.

* **Building Solutions with Large Language Models on Azure** *(Video • 3 min)* — High-level overview of the course arc, from understanding model internals and prompt engineering to RAG, fine-tuning, and production deployment on Azure.
* **Learning Paths and Prerequisites for Working with LLMs** *(Reading • 5 min)* — Outlines the recommended background knowledge and how this course connects to the broader Microsoft Generative AI Engineering track.

---

## Part 1: Introduction to LLMs & Transformer Architecture

The first half of Module 1 unpacks what happens under the hood between the moment a user submits a prompt and the moment an LLM returns a response. It moves sequentially from raw text tokenization to vector embeddings, Transformer architecture, and autoregressive generation.

### Core Concepts Covered

* **Tokenization & Sub-word Tokens:** To handle vast vocabularies and rare words (e.g., breaking `"decentralization"` into `["de", "central", "ization"]`), LLMs rely on tokenizers that split text into **sub-word tokens**. This lets the model recognize familiar roots and affixes without requiring an unbounded dictionary.
* **Embeddings:** Once text is tokenized, each token is mapped into a high-dimensional numerical vector (**embedding**) that encodes its semantic meaning so the model can process language mathematically.
* **The Transformer Architecture:** Rather than processing words strictly one at a time, modern LLMs stack many identical Transformer layers that process the entire input sequence in parallel. Each layer combines a **self-attention mechanism** with a **feed-forward network**.
* **Self-Attention:** Weighs the relevance of every word against every other word in the sequence regardless of distance, enabling long-range contextual understanding (for example, correctly linking `"approved"` back to `"document"` across a complex clause).
* **Positional Encodings:** Because parallel processing does not inherently preserve word order, positional encoding vectors are added to the input embeddings to supply explicit sequence-order information.
* **Layer Normalization & Feed-Forward Networks:** Stabilize activations during training and process each token's contextual representation.


* **Autoregressive Generation & Text Completion:** At their core, LLMs perform **autoregressive token generation**—evaluating all preceding tokens to calculate probability distributions over the vocabulary and predict the next most likely token. In user-facing apps, this drives **prompt-and-response interactions** and **text completion**.
* **Real-World Impact:** LLMs augment workforce productivity by automating repetitive language tasks (such as drafting technical documentation) and distilling vast volumes of unstructured, domain-specific text (such as summarizing lengthy patient histories for clinicians).

### Learning Content & Activities

* **Introduction to LLMs and prompt engineering** *(Video • 2 min)* — Introduces the dual focus of Module 1: model architecture and effective prompting.
* **The impact of LLMs** *(Video • 5 min)* — Examines practical enterprise applications and productivity gains across industries.
* **Overview of LLM interaction** *(Reading • 10 min)* — Covers the foundational prompt-and-response pattern and core tasks like text completion.
* **Exploring LLM architecture** *(Reading • 15 min)* — Introduces the high-level design of modern language models, contrasting model families like GPT and BERT.
* **LLM fundamentals: From tokens to sequential models** *(Reading • 15 min)* — Traces how raw text becomes sub-word tokens and numerical embeddings.
* **The blueprint of modern LLMs: The transformer architecture** *(Reading • 15 min)* — Deep dive into stacked Transformer blocks, self-attention, positional encodings, and feed-forward layers.
* **A look inside an LLM: From prompt to response** *(Video • 5 min)* — Visual walkthrough of the end-to-end inference pipeline.
* **Interacting with LLMs: Basics** *(Practice Assignment • 30 min)* — Hands-on practice with basic LLM queries and observing model behavior.
* **Insights from LLM interactions** *(Reading • 10 min)* — Key takeaways on interpreting model outputs and recognizing strengths and limitations.
* **LLM architecture: Practice Quiz** *(Practice Assignment • Submitted • Grade: **60%**)* — Knowledge check covering Transformer components, tokenization, embeddings, and sequential generation.

---

## Part 2: Prompt Engineering and Optimization

The second half of Module 1 shifts from how models work to how engineers reliably steer them. It covers foundational prompting techniques through advanced reasoning strategies, pairing conceptual readings with hands-on refinement inside **Azure AI Foundry**.

### Core Concepts Covered

* **Why Prompt Engineering Matters:** Well-crafted initial instructions and system prompts align an LLM's conversational style, tone, and behavior with specific brand, service, or task guidelines—without needing to retrain the model.
* **Specificity & Structured Instructions:** Explicit, unambiguous commands (defining the target audience, exact fields to extract, and output format such as bullet points or lists) eliminate guesswork and yield dramatically more relevant and reliable outputs than open-ended requests.
* **Persona & Voice Prompting:** Assigning a role (e.g., *"You are an expert debate coach with 20 years of experience"*) or specifying tone (*"friendly and casual"*) primes the model to adopt a consistent style, voice, and level of expertise.
* **Few-Shot Prompting:** Providing a small number of complete input-output examples ("shots") directly within the prompt to demonstrate the desired pattern or format before presenting the new task.
* **Chain-of-Thought (CoT) Reasoning:** Guiding the model to work through complex problems step by step to improve reasoning accuracy.
* **Iterative Design Process:** Prompt engineering is inherently cyclical—testing a prompt, spotting missing details or formatting flaws, adding targeted constraints (e.g., structural rules or cues like paying attention to currency symbols and percentages), and re-evaluating until the output meets quality goals.

### Learning Content & Activities

* **Why Prompt Engineering Matters** *(Video • 4 min)* — Explains how prompt design directly shapes response quality, alignment, and reliability.
* **Techniques in prompt engineering** *(Reading • 15 min)* — Surveys core techniques including zero-shot, few-shot, persona/role prompting, and chain-of-thought reasoning.
* **Crafting effective prompts** *(Video • 6 min)* — Demonstrates practical ways to add context, constraints, and structure to prompts.
* **Build and refine a prompt in Azure AI Foundry** *(Lab • 1 hour)* — Hands-on lab applying iterative prompt engineering inside the Azure AI Foundry interface.
* **Creating successful prompts** *(Practice Assignment • 1 hour)* — Guided activity designing targeted prompts for specific tasks and output formats.
* **Prompt engineering success strategies** *(Reading • 10 min)* — Best practices for testing, debugging, and systematically refining prompts.
* **Prompt engineering skills: Practice Quiz** *(Practice Assignment • 30 min)* — Knowledge check reinforcing prompting patterns and optimization strategies.
* **Interpreting and Refining LLM Outputs** *(Dialogue • 15 min)* — Interactive discussion on evaluating LLM responses and troubleshooting common failure modes.
* **Applying LLM Fundamentals and Prompt Engineering in Practice** *(Video • 2 min)* — Wrap-up connecting Transformer fundamentals back to practical prompt engineering workflows.

---

## Required Assessment

* **Graded Quiz: LLM Fundamentals and Prompt Engineering**
*Type:* Graded Assignment • *Duration:* 30 min
*Status:* Completed — **100%** (Submitted Oct 20, 11:37 PM IST; passing grade: 80%)
*Overview:* Tests mastery of positional encodings, autoregressive token generation, embeddings, instruction specificity, few-shot prompting, persona/voice directives, iterative prompt refinement, Transformer architecture, prompt-and-response interaction, and LLM workforce productivity impacts.
