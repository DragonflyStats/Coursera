### Module 1: Understanding Core Generative Models

**Course:** *Core Generative Models and Techniques* (Course 2 of 5 — *Microsoft Generative AI Engineering* Professional Certificate)

**Status:** 8 min of videos left | 45 min of readings left | All graded assessments completed

**Graded Assessment:** *Module 1 evaluation: Graded Quiz* — **90%** (Passed)

**Module Objective:** Establish a broad architectural foundation of core generative AI models beyond Large Language Models—exploring **Generative Adversarial Networks (GANs)**, **autoregressive models**, and **diffusion models**—while comparing training frameworks (**PyTorch** and **TensorFlow**) and learning foundational strategies for training, tuning, and evaluating models on Azure.

---

**Important Notice on the Azure Interface**

Screencast videos and screenshots were last updated in late 2025. Microsoft may have updated the Azure interface since then; if steps look different in your current Azure environment, follow the active interface while keeping the underlying concepts and learning objectives in mind.

---

### Course Orientation

The module opens with a brief introduction to the certification track, course goals, and recommended background before diving into generative architectures:

* **Introduction to Microsoft Generative AI Engineering certification** *(Video • 3 min)* — Frames how the 5-course specialization fits together.
* **Introduction to core generative models and techniques course** *(Video • 3 min)* — Outlines the progression from core architectures to autoregressive modeling, diffusion models, and Azure ML Designer.
* **Course syllabus and recommended background** *(Reading • 5 min)* — Details prerequisites (Python programming and foundational machine learning/deep learning knowledge) and module structure.

---

### Part 1: Core Generative Architectures & Model Parameters

The first instructional block surveys the three primary families of generative AI models, contrasts how they produce outputs, and introduces how model parameters control generated results.

#### Core Concepts Covered

* **Generative Adversarial Networks (GANs):** Architecture composed of two competing neural networks—a generator that produces synthetic outputs and a discriminator that evaluates them against real data—widely used for image synthesis and data augmentation.
* **Autoregressive Models:** Sequential models that generate each new element conditioned on previously generated values, suited for text generation, translation, and chronological time-series forecasting.
* **Diffusion Models:** Iterative models that transform random noise into high-fidelity outputs through a learned denoising process, powering modern image generation and editing workflows.
* **Model Parameters & Output Control:** Understanding how configuration parameters shape model behavior, quality, diversity, and consistency during generation.

#### Learning Content & Activities

* **Core models in generative AI** *(Video • 4 min)* — High-level overview of the generative AI model landscape beyond LLMs.
* **Exploring GANs, Autoregressive, and Diffusion models** *(Reading • 20 min)* — Deep dive into the underlying principles, architectures, and use cases of each model family.
* **Visualizing model outputs: GANs, Autoregressive, and Diffusion** *(Video • 7 min)* — Compares how each architecture behaves and what its generated outputs look like in practice.
* **A tour of generative models: First encounters** *(Practice Assignment • 30 min)* — Hands-on exploration comparing different generative models.
* **Introduction to Model Parameters** *(Reading • 10 min)* — Explains key parameters that govern model generation and output characteristics.
* **Controlling the output: A parameter tuning activity** *(Practice Assignment • 30 min)* — Guided exercise adjusting parameters to observe direct effects on model outputs.
* **Insights on model functionality** *(Reading • 10 min)* — Synthesizes takeaways on strengths, limitations, and appropriate use cases across model types.
* **Core generative models quiz: Practice Quiz** *(Practice Assignment • Submitted • Grade: **60%**)* — Practice check reinforcing architectural differences and parameter controls.

---

### Part 2: Training Frameworks, Strategies & Azure AI Foundry

The second half transitions from model theory to practical implementation—comparing leading deep learning frameworks, running pre-trained models in Azure AI Foundry, and troubleshooting training runs.

#### Core Concepts Covered

* **Training Libraries & Frameworks:** Comparing **PyTorch** and **TensorFlow** for designing, training, and experimenting with generative AI architectures.
* **Using Pre-Trained Models in Azure AI Foundry:** Leveraging ready-to-use foundation models inside Azure AI Foundry to accelerate prototyping without training from scratch.
* **Training & Evaluation Strategies:** Structuring model training runs, monitoring progress, diagnosing common training challenges, and selecting the right model/framework combination for a specific business scenario.

#### Learning Content & Activities

* **Introduction to training libraries and strategies** *(Reading • 15 min)* — Compares PyTorch and TensorFlow workflows alongside core generative model training strategies.
* **Using a pre-trained model in Azure AI Foundry** *(Video • 5 min)* — Walkthrough of selecting and running a pre-trained model inside Azure AI Foundry.
* **Applying model training and evaluation strategies** *(Practice Assignment • 1h)* — Hands-on lab applying training and evaluation techniques.
* **Analyzing training challenges and strategies** *(Reading • 10 min)* — Reviews common failure modes during generative model training and how to address them.
* **Training strategies assessment: Practice Quiz** *(Practice Assignment • 30 min)* — Knowledge check covering frameworks, Azure training workflows, and evaluation methods.
* **Troubleshooting your first training run** *(Dialogue • 15 min)* — Interactive discussion walking through diagnosing and resolving issues in an initial training job.
* **Choosing the right model and framework: a case study** *(Reading • 10 min)* — Scenario-based reading on matching generative architectures and frameworks to real-world requirements.

---

### Required Assessment & Wrap-Up

* **Module 1 evaluation: Graded Quiz** *(Graded Assignment • Submitted • Grade: **90%**)* — Evaluates mastery of GANs, autoregressive models, diffusion models, output-controlling parameters, PyTorch vs. TensorFlow trade-offs, and foundational Azure training strategies.
* **Module 1 summary: From core theories to training fundamentals** *(Video • 3 min)* — Consolidates Module 1's conceptual and practical foundations before moving into **Module 2: *Implementing autoregressive models***.
