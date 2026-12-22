### Module 3: Building Your First AI Application

**Course:** *Getting Started with Generative AI in Azure* (Course 1 of 5 — *Microsoft Generative AI Engineering* Professional Certificate)

**Level:** Intermediate

**Graded Assessment:** *Graded Quiz: Module 3 Evaluation* — **100%** (Completed)

**Practice Assessments:** *Practice Quiz: Application Design Knowledge* (**87.50%**) | *Practice Quiz: AI Application Testing and Enhancement* (**100%**)

**Remaining Optional Content:** 32 min of readings | *Application Framework Construction* (1h lab) | *AI Application Optimization Strategies* (dialogue)

---

#### Module Objective

Module 3 shifts from experimentation inside the portal to actually building a working, end-to-end **text generation application** powered by **Microsoft Foundry**. Each lesson is scaffolded so learners understand architectural and design choices before writing integration code. The first half focuses on the application blueprint—defining requirements, choosing an appropriate model, and connecting the backend API layer to a Foundry endpoint using a pre-built UI. The second half focuses on evaluating output quality, applying prompt engineering and parameter tuning, and iterating toward reliable real-world performance. *(Note: This module deliberately excludes fine-tuning and MLOps, keeping the focus on building a well-tested application with pre-built models.)*

---

#### Part 1: Blueprint, Model Selection & API Integration

The first half of Module 3 covers how to design and wire up the core framework of a text generation app:

* **Blueprint of a Text Generation App** *(Video • 6 min)* — Establishes the foundational design checklist before writing any code:
* **Define Application Goals, Features & Workflows First:** Establish the main tasks, user needs, and core workflow before picking a model, designing UI branding, or writing deployment scripts.
* **Specify Input and Output Formats:** Clearly define the sources and formats for required input data (e.g., customer queries, news articles) alongside the expected structure for generated outputs (e.g., summaries, reports, business letters).


* **Choosing the Right Model for Your Application** *(Reading • 11 min)* — Explains how to select an appropriate pre-built model from the **Model Catalog** based on the application's task, accuracy needs, and latency/cost trade-offs. Within the application architecture, the **deployed model** serves as the core AI engine responsible for generating contextual text based on user or API input.
* **Designing Your Application's API** *(Reading • 11 min)* — Details how the API layer connects your application backend to the deployed Microsoft Foundry endpoint cleanly, keeping prompt handling, inputs, and structured responses organized.
* **Setting the Stage for Your First AI Application** *(Video • 4 min)* — Re-recorded screencast walking through the current Microsoft Foundry portal to prepare the deployment and integration environment.
* **Hands-On & Practice:** *Application Framework Construction* *(Practice Assignment • 1h)* — Builds the application's core framework on top of a pre-built UI so focus remains strictly on the AI integration, followed by *Practice Quiz: Application Design Knowledge* (**87.50%**).

---

#### Part 2: Testing, Evaluation & Prompt Engineering Refinement

The second half of Module 3 moves from getting the app working to making its outputs consistently accurate, clear, and aligned with user expectations:

* **Improving AI Output Through Prompt Engineering and Parameter Tuning** *(Reading • 10 min)* — Shows how targeted prompt revisions solve real output flaws without retraining a model. Key techniques reinforced in the Module 3 evaluation include:
* Providing **explicit examples and context** inside prompt templates (e.g., adding a sample greeting and closing statement when generated business letters lack them, or supplying missing story details in a short-story generator).
* Iteratively testing **different prompt versions and generation parameters** (such as temperature and max tokens) to find the most effective configuration.


* **AI Application Optimization Strategies** *(Dialogue • 15 min)* — Explores practical evaluation methods for verifying output quality before and after launch:
* **Realistic Input Testing:** Running a diverse set of realistic, varied queries (including challenging edge cases) to verify accuracy, appropriateness, and tone.
* **Benchmarking Against Approved Standards:** Comparing generated outputs against source materials (e.g., comparing news summaries to original articles), clarity/style guidelines, or high-quality human-written examples (e.g., approved support emails).
* **Structured User Feedback & Pre-Release Fixes:** Gathering end-user feedback after trial use to catch misunderstandings, and fixing defects found in testing before wide release.


* **Practice & Assessment:** *Practice Quiz: AI Application Testing and Enhancement* (**100%**).

---

#### Module Assessment Summary

* **Graded Quiz: Module 3 Evaluation** (**100%**, Completed) — Confirms mastery of:
* Starting an application framework by defining **goals, main features, workflows, and input/output formats** rather than jumping straight to model selection or UI branding.
* Recognizing the **deployed model from the Model Catalog** as the core text-generation component.
* Applying **prompt engineering** (adding context, instructions, and sample templates) to fix missing or unclear output elements.
* Validating output quality through **diverse realistic inputs, benchmarking against source/approved examples, style guidelines, and structured end-user feedback**.
* Recognizing conceptually that **fine-tuning** (covered in later courses) adapts a model's responses to better fit company-specific needs and domain context.
