# Core Generative Models and Techniques

[![Program](https://img.shields.io/badge/Program-Microsoft%20Generative%20AI%20Engineering-0078D4?logo=microsoft)](https://www.coursera.org/)
[![Course](https://img.shields.io/badge/Course-2%20of%205-blue)](#course-overview)
[![Status](https://img.shields.io/badge/Status-Completed%20(Nov%2015%2C%202026)-success)](#graded-assessments)
[![Platform](https://img.shields.io/badge/Platform-Microsoft%20Azure-0078D4?logo=microsoftazure)](https://azure.microsoft.com/)

Notes, quizzes, and lab materials from **Core Generative Models and Techniques** by Microsoft—**Course 2 of 5** in the *Microsoft Generative AI Engineering Professional Certificate* on Coursera[cite: 1].

---

## Course Overview

| Detail | Info |
| :--- | :--- |
| **Provider** | Microsoft (via Coursera) |
| **Specialization** | Microsoft Generative AI Engineering (Course 2 of 5) |
| **Level** | Intermediate |
| **Commitment** | ~2.5 weeks (8 hours/week) |
| **Prerequisites** | Python programming, foundational machine learning & deep learning |
| **Completed** | November 15, 2026 |

This course explores core generative AI architectures beyond Large Language Models—including Generative Adversarial Networks (GANs), autoregressive models, and diffusion models—using popular frameworks (PyTorch and TensorFlow) and Microsoft Azure tools. Hands-on modules cover sequential data and time-series forecasting with `TimeGEN-1` in Microsoft Foundry, high-fidelity image generation and editing (inpainting, outpainting, guidance scale, seeds), and rapid low-code ML pipeline prototyping with **Azure Machine Learning Designer**.

> **Azure Interface Notice:** Course screencasts and screenshots were last updated in late 2025. As Microsoft updates the **Microsoft Foundry** (formerly *Azure AI Foundry*) and Azure ML interfaces over time, specific UI navigation steps may vary slightly, though the underlying architectures and workflows remain unchanged.

---

## Graded Assessments

| Module | Assessment | Score | Status |
| :--- | :--- | :---: | :---: |
| **Module 1** | Module 1 evaluation: Graded Quiz | — | Completed |
| **Module 2** | Module 2 evaluation: Graded Quiz *(Autoregressive Models, Decoding & Hyperparameter Tuning)* | — | Completed |
| **Module 3** | Module 3 evaluation: Graded Quiz *(High-Fidelity Image Generation with Diffusion Models)* | **100%** | Completed |
| **Module 4** | Module 4 evaluation: Graded Quiz *(Foundations of ML Pipelines with a Visual Designer)* | — | Completed |

---

## Course Modules

### Module 1: Understanding Core Generative Models
Introduces the landscape of core generative architectures beyond LLMs and practical training considerations on Azure.
* **Key Topics:** Generative Adversarial Networks (GANs), autoregressive models, diffusion models, comparing **PyTorch** vs. **TensorFlow**, and foundational model-training strategies on Azure.
* **Items:** 19 lessons/activities | **Graded Quiz:** Module 1 evaluation

### Module 2: Implementing Autoregressive Models
Deep dive into autoregressive models for sequential data generation—covering both text generation and time-series forecasting.
* **Key Topics:** Next-token prediction, conversational context windows, chronological time-series data structuring, implementing **TimeGEN-1** in **Microsoft Foundry**, decoding strategies (beam search vs. greedy search), temperature scaling, and automated hyperparameter tuning with **Azure HyperDrive**.
* **Items:** 16 lessons/activities | **Graded Quiz:** Module 2 evaluation

### Module 3: High-Fidelity Image Generation with Diffusion Models
Explores how diffusion models generate and edit photorealistic visuals from text prompts through iterative denoising.
* **Key Topics:** Random noise starting point & denoising process, stylistic prompt engineering, **inpainting** (localized edits), **outpainting** (canvas expansion), negative prompts, text-rendering limitations, **guidance scale** trade-offs, and **seed values** for compositional consistency.
* **Hands-on Labs:** Generating and refining images with diffusion models; Inpainting and Outpainting; Combining diffusion techniques for a master image.
* **Items:** 16 lessons/activities | **Graded Quiz:** 100%

### Module 4: Foundations of ML Pipelines with a Visual Designer
Pivots from code-centric development to a visual, low-code drag-and-drop environment for rapid prototyping and pipeline development.
* **Key Topics:** Building, training, evaluating, and preparing ML model pipelines for real-world deployment using **Azure Machine Learning Designer**, establishing foundational MLOps lifecycle skills.
* **Items:** 18 lessons/activities | **Graded Quiz:** Module 4 evaluation

---

## Suggested Repository Structure

```text
.
├── README.md
├── module-1-core-generative-models/
│   ├── notes.md
│   └── graded-quiz.md
├── module-2-autoregressive-models/
│   ├── notes.md
│   └── graded-quiz.md
├── module-3-diffusion-models/
│   ├── notes.md
│   ├── graded-quiz.md
│   └── labs/
└── module-4-azure-ml-designer/
    ├── notes.md
    └── graded-quiz.md
