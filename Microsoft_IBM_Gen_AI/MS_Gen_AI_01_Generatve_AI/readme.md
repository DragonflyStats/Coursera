# Getting Started with Generative AI in Azure

[![Program](https://img.shields.io/badge/Program-Microsoft%20Generative%20AI%20Engineering-0078D4?logo=microsoft)](https://www.coursera.org/)
[![Course](https://img.shields.io/badge/Course-1%20of%205-blue)](#course-overview)
[![Status](https://img.shields.io/badge/Status-Completed%20(Nov%2015%2C%202026)-success)](#graded-assessments)
[![Platform](https://img.shields.io/badge/Platform-Microsoft%20Foundry-0078D4?logo=microsoftazure)](https://azure.microsoft.com/)

Notes, quizzes, and lab materials from **Getting Started with Generative AI in Azure** by Microsoft—**Course 1 of 5** in the *Microsoft Generative AI Engineering Professional Certificate* on Coursera.

---

## Course Overview

| Detail | Info |
| :--- | :--- |
| **Provider** | Microsoft (via Coursera) |
| **Specialization** | Microsoft Generative AI Engineering (Course 1 of 5) |
| **Level** | Intermediate |
| **Commitment** | ~2.5 weeks (8 hours/week) |
| **Prerequisites** | Foundational programming skills (particularly Python) |
| **Completed** | November 15, 2026 |

This course provides a hands-on introduction to generative AI development within the Microsoft Azure ecosystem. It covers core generative AI fundamentals, navigating and running structured experiments in **Microsoft Foundry** (formerly *Azure AI Foundry*), building and refining a first text generation application, and applying Responsible AI safeguards—including content filters, prompt injection defenses, and ethical documentation.

---

## Graded Assessments

| Module | Assessment | Score | Status |
| :--- | :--- | :---: | :---: |
| **Module 1** | Graded Quiz: Module 1 Evaluation — Generative AI Fundamentals | **98%** | Completed |
| **Module 2** | Graded Quiz: Module 2 Evaluation | **100%** | Completed |
| **Module 3** | Graded Quiz: Module 3 Evaluation | **100%** | Completed |
| **Module 4** | Graded Quiz: Text Generation App Assessment | **100%** | Completed |

---

## Course Modules

### Module 1: Fundamentals of Generative AI
Builds the conceptual foundation before touching any tools—situating generative AI within the broader AI/ML/Deep Learning landscape.
* **Key Topics:** Real-world applications of generative AI, discriminative vs. generative models, traditional programming vs. machine learning, deep learning neural networks, the transition from rule-based to learning-based AI, backpropagation, RNNs/LSTMs, and Transformer self-attention.
* **Practice Quiz:** AI Architecture Understanding (**100%**) | **Graded Quiz:** **98%**

### Module 2: Getting Acquainted with Microsoft Foundry
Introduces **Microsoft Foundry** (formerly *Azure AI Foundry*) for environment setup, project organization, and structured AI experimentation.
* **Key Topics:** Creating and naming a Foundry project, Model Catalog, Chat Playground, Data + Indexes, Models + Endpoints, shared documentation, and adjusting generation parameters (`temperature`, `top-p`, and `reasoning effort`).
* **Graded Quiz:** **100%**

### Module 3: Building Your First AI Application
Moves from architectural blueprint to a working, tested text generation application using pre-built models in Microsoft Foundry. *(Excludes fine-tuning and MLOps.)*
* **Key Topics:** Defining application goals/inputs/outputs, selecting a model from the Model Catalog, connecting the backend API layer to the Foundry endpoint, testing with realistic inputs, benchmarking against approved examples, and prompt engineering refinement.
* **Practice Quizzes:** Application Design Knowledge (**87.50%**), AI Application Testing and Enhancement (**100%**) | **Graded Quiz:** **100%**

### Module 4: Ethical AI Usage and Project Completion
Integrates Responsible AI directly into the development workflow rather than treating it as an afterthought.
* **Key Topics:** Core Responsible AI principles (accountability, transparency, safety, reliability), standardized ethical evaluation frameworks, bias and hallucinations, Azure's Responsible AI toolkit in Microsoft Foundry, content filters, prompt injection defenses, and documenting value-based considerations.
* **Practice Quizzes:** Ethical AI Implementation Skills (**100%**), Ethical Considerations in AI Development (**100%**) | **Graded Quiz:** **100%**

---

## Suggested Repository Structure

```text
.
├── README.md
├── module-1-generative-ai-fundamentals/
│   ├── notes.md
│   └── graded-quiz.md
├── module-2-microsoft-foundry/
│   ├── notes.md
│   └── graded-quiz.md
├── module-3-first-ai-application/
│   ├── notes.md
│   ├── graded-quiz.md
│   └── labs/
└── module-4-ethical-ai-project/
    ├── notes.md
    ├── graded-quiz.md
    └── final-project/
