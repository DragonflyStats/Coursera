### Module 4: Ethical AI Usage and Project Completion

**Course:** *Getting Started with Generative AI in Azure* (Course 1 of 5 — *Microsoft Generative AI Engineering* Professional Certificate)

**Level:** Intermediate

**Graded Assessment:** *Graded Quiz: Text Generation App Assessment* — **100%** (10/10; Submitted Oct 12, 12:38 PM IST; passing threshold: 80%)

**Practice Assessments:** *Practice Quiz: Ethical AI Implementation Skills* (**100%**) | *Practice Quiz: Ethical Considerations in AI Development* (**100%**)

**Remaining Optional Content:** 30 min of readings | 2 practice assignments | 2 dialogues | Role play

---

#### Module Objective

Building a capable AI application is only part of the job—building one you can stand behind is the other. Module 4 weaves **Responsible AI** directly into the development workflow rather than treating it as an afterthought. The first half establishes the ethical grounding: core principles, a standardized ethical evaluation framework, how bias and hallucinations arise, and a tour of Azure's built-in responsible AI toolkit in **Microsoft Foundry**. The second half shifts into practice—implementing content filters and prompt injection defenses, completing the final enhanced and documented text generation application, and validating readiness through a role play and graded assessment.

---

#### Part 1: Ethical Grounding, Principles & Responsible AI Toolkit

The lesson sequence intentionally introduces the ethical framework before examining specific failure modes, giving learners the principles before the problems:

* **Embedding Ethics in AI** *(Video • 3 min)* & **Guidelines for Responsible AI Use** *(Reading • 10 min)* — Covers the core principles of Responsible AI:
* **Accountability:** Ensuring mechanisms exist to determine who is responsible for an AI system's operation and unexpected negative outcomes.
* **Transparency:** Communicating clearly how the system works, what safeguards are in place, and what its limitations are.
* **Safety & Reliability:** Verifying that the system operates safely and consistently for users.


* **Creating an Ethical AI Framework** *(Reading • 10 min)* — Explains the primary advantage of using a single standardized review method across every AI project: it provides a **consistent, repeatable, and trackable method for assessing and mitigating ethical risks**.
* **Understanding Bias and Hallucinations in Generative AI** *(Reading • 10 min)* — Breaks down how these failures arise and why they matter:
* **Bias:** Occurs when a model learns and reproduces patterns of unequal historical treatment from its training data at scale (for example, a hospital symptom checker trained on 10 years of clinical records recommending fewer follow-up tests to patients over 60 despite identical symptoms).
* **Hallucinations:** Occur when a generative model produces plausible-sounding outputs that do not reflect reality or the underlying source facts.


* **Introducing Microsoft Foundry's Responsible AI Toolkit** *(Video • 3 min)* — Re-recorded screencast walking through Azure's built-in safety and governance features directly inside the Microsoft Foundry portal.

---

#### Part 2: Technical Safeguards, Documentation & Final Project

The second half moves from ethical principles into hands-on engineering safeguards and project delivery:

* **Implementing Responsible AI in Practice** *(Practice Assignment • 30 min)* & **Bridging the Gap Between Ethical Principles and Technical Safeguards** *(Dialogue • 15 min)* — Focuses on two critical technical defenses in Azure:
* **Content Filters:** Ready-to-use, configurable built-in safeguards in Microsoft Foundry that detect and block inappropriate, offensive, or harmful content in both user inputs and AI-generated outputs—faster and more reliable than building filters from scratch.
* **Prompt Injection Defenses:** Protecting applications against malicious user inputs containing hidden commands designed to override the intended task (e.g., tricking a product chatbot into leaking customer email addresses from a database).
* **Testing Safeguards Directly:** Once content filters are enabled, the next logical step is **conducting tests with inappropriate prompts** to verify directly that the filters block them as intended.


* **Practice Quiz: Ethical AI Implementation Skills** *(Practice Assignment • 100%)* — Confirms understanding of content filters, prompt injection risks, and safeguard validation.
* **Final Project Brief and Success Criteria** *(Reading • 10 min)* & **Documenting Responsible AI Practices** *(Practice Assignment • 1h)* — Guides learners through delivering an enhanced, documented text generation application that integrates both technical functionality and ethical safeguards into the core pipeline (rather than bolting them on separately). Key documentation principles highlighted in the evaluation:
* Documenting the **value-based considerations** addressed and the **safety features implemented** provides direct evidence that ethical principles shaped development.
* Comprehensive documentation is treated as equal in importance to the working tool itself for two reasons: it provides **transparency** about safeguards and limitations, and it **demonstrates that responsible considerations shaped the development process**, not just the final output.


* **Prioritizing Ethics in AI Development** *(Dialogue • 15 min)*, **Practice Quiz: Ethical Considerations in AI Development** *(100%)*, & **Reviewing an AI Application for Responsible Use** *(Role Play • 15 min)* — Connects governance and documentation to real-world stakeholder review ahead of launch.

---

#### Module Assessment & Course Wrap-Up

* **Graded Quiz: Text Generation App Assessment** (**100%**, 10/10) — Confirms mastery of:
* Core Responsible AI principles (**Accountability**, **Transparency**, **Safety**, **Reliability**) and standardized risk-assessment frameworks.
* Identifying **historical bias** in training data vs. hallucinations, model drift, and prompt injection attacks.
* Leveraging **Microsoft Foundry's built-in content filters** and actively testing them with adversarial/inappropriate prompts.
* Integrating safeguards directly into the generation pipeline and documenting **value-based considerations**, safeguards, and limitations.


* **Course Summary** *(Video • 2 min)* — Wraps up *Getting Started with Generative AI in Azure* (Course 1 of 5 in the *Microsoft Generative AI Engineering* Professional Certificate).
