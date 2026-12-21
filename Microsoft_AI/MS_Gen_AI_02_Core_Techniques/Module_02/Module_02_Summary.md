### Module 2: Implementing Autoregressive Models

**Course:** *Core Generative Models and Techniques* (Course 2 of 5 — *Microsoft Generative AI Engineering* Professional Certificate)

**Status:** All videos completed | 20 min of readings left | All graded assessments completed

**Graded Assessment:** *Module 2 evaluation: Graded Quiz* — **100%** (Passed)

**Module Objective:** Build a deep understanding of how autoregressive models generate sequential data—spanning both **text generation** and **time-series forecasting**—implement models like **TimeGEN-1** in **Azure AI Foundry** (Microsoft Foundry), and apply decoding and hyperparameter-tuning strategies to keep generated sequences coherent, accurate, and production-ready.

---

**Important Notice on the Azure Interface**

Screencast videos and screenshots were last updated in late 2025. Microsoft may have updated the Azure interface since then; if steps look different in your current Azure environment, follow the active interface while keeping the underlying concepts and learning objectives in mind.

---

### Part 1: Foundations of Autoregressive Sequential Modeling

The first half of Module 2 introduces the core mechanics behind autoregressive generation and guides learners through creating their first sequential outputs inside **Azure AI Foundry**.

#### Core Concepts Covered

* **Next-Token Prediction:** Autoregressive models generate each new element in a sequence conditioned directly on all preceding elements—mathematically modeled as $P(w_t \mid w_1, w_2, \dots, w_{t-1})$. In text generation, translation, and multi-turn chatbots, coherence depends on maintaining the full preceding context window so every new token or reply is conditioned on prior inputs.


* **Chronological Time-Series Data:** When applying autoregressive models to forecasting (such as predicting hourly website traffic or daily hospital patient visits), historical observations must be arranged into a **continuous, chronologically ordered sequence** so the model can learn temporal dependencies across time steps.


* **Implementing Models in Azure AI Foundry:** Configuring and running pre-trained sequential and forecasting models such as **TimeGEN-1** inside Azure AI Foundry to produce sequence predictions from historical inputs.

#### Learning Content & Activities

* **Mastering sequential data with autoregressive models** *(Video • 2 min)* — Introduces sequential data generation and the scope of Module 2.
* **Sequential data with autoregressive models** *(Video • 3 min)* — Explains how autoregressive models condition each output step on prior sequence values.
* **Autoregressive model techniques** *(Reading • 10 min)* — Surveys foundational techniques for text and time-series sequence generation.
* **A first look at generating sequences in Azure AI Foundry** *(Video • 3 min)* — Walkthrough of setting up and testing sequential generation inside Azure AI Foundry.
* **Basic sequential data generation** *(Practice Assignment • Started)* — Hands-on exercise producing initial sequential outputs.
* **Autoregressive models in practice** *(Reading • 10 min)* — Connects theoretical sequence modeling to practical real-world use cases.
* **Autoregressive model skills: Practice Quiz** *(Practice Assignment • Submitted • Grade: **80%**)* — Knowledge check reinforcing next-token prediction, sequence ordering, and basic autoregressive modeling.

---

### Part 2: Advanced Decoding, Output Control & Production Optimization

The second half of Module 2 moves from basic generation to controlling output quality, balancing latency against accuracy, and preparing forecasting workflows for production.

#### Core Concepts Covered

* **Temperature Scaling:** Temperature adjusts the sharpness of the softmax probability distribution before token selection. Setting a **low temperature near 0** makes outputs conservative and deterministic—favoring the most statistically probable, conventional tokens (ideal for low-risk legal disclaimers or repeatable outputs).


* **Decoding Strategies (Greedy Search vs. Beam Search):**
* **Greedy search** selects only the single highest-probability token at each step to minimize latency, with the trade-off that responses may occasionally be slightly less polished or fluent.


* **Beam search** tracks multiple candidate sequences in parallel (a beam width of 1 reduces to greedy decoding). Increasing beam width (e.g., to 3 or 5) helps discover more globally optimal sequences in tasks like code generation.




* **Long-Range Context with Self-Attention:** Unlike older sequential models (such as standard RNNs or LSTMs), Transformer **self-attention** computes relationships across all tokens in the context window simultaneously—allowing instant cross-referencing across long documents (such as legal filings).


* **Automated Hyperparameter Tuning:** When optimizing parameters like **sequence length** to balance inference speed and predictive accuracy (e.g., in fast-moving fintech applications), tools like **Azure Machine Learning HyperDrive** systematically run and compare trials to find the optimal configuration.



#### Learning Content & Activities

* **Exploring advanced sequential methods** *(Reading • 15 min)* — Deep dive into decoding strategies, control parameters, and Transformer-based sequence modeling.
* **Advanced techniques in sequential modeling** *(Video • 3 min)* — Demonstrates controlling model outputs to maintain coherence and quality.
* **Implement autoregressive model techniques for sequential tasks** *(Practice Assignment • 1h)* — Applied hands-on lab implementing advanced sequential modeling and output control.
* **Tradeoffs in advanced sequential modeling techniques** *(Reading • 10 min)* — Examines practical trade-offs between latency, fluency, determinism, and compute cost.
* **Advanced sequential assessment: Practice Quiz** *(Practice Assignment • Submitted • Grade: **60%**)* — Practice assessment covering decoding methods, temperature control, and hyperparameter tuning.
* **From Prototype to Production: Optimizing Sequential Models** *(Reading • 10 min)* — Covers turning prototype sequential models into reliable, optimized production services.
* **Refining sequential strategies** *(Dialogue • 15 min)* — Interactive discussion on troubleshooting and tuning sequential model pipelines.
* **Case study: building a production-ready forecasting system** *(Reading • 10 min)* — Walks through an end-to-end architectural case study for deploying an autoregressive forecasting system.

---

### Required Assessment & Wrap-Up

* **Module 2 evaluation: Graded Quiz** *(Graded Assignment • Submitted • Grade: **100%**)* — Verifies mastery of next-token prediction, multi-turn conversational context, temperature scaling, chronological time-series data preparation, Transformer self-attention, beam width vs. greedy search trade-offs, and automated tuning with Azure HyperDrive.


* **Module 2 summary: From next-token prediction to advanced forecasting** *(Video • 2 min)* — Consolidates the progression from basic sequential prediction to controlled, production-ready forecasting models.
