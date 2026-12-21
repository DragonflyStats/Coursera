## Microsoft: Working with Large Language Models using Azure

### Graded Quiz: LLM Fundamentals and Prompt Engineering

**Score:** 100% (10/10)

**Submitted:** Oct 20, 11:37 PM IST

**Passing Threshold:** 80%

---

### Question 1

An AI engineer is explaining that a Transformer-based LLM processes all words in a sentence at the same time to understand context. However, because of this parallel processing, a specific component is required to give the model information about the original word order. Which component is responsible for this? Select the best answer.

* **A)** The layer normalization component that stabilizes activations
* **B)** The positional encodings that are added to the input
* **C)** The feed-forward networks that process the output of each block
* **D)** The token embedding vectors that capture word meaning

**Correct Answer:** **B) The positional encodings that are added to the input**

> **Explainer:** Positional encodings are vectors added to the word embeddings to provide the model with explicit information about the position of each word in the original sequence.

---

### Question 2

An LLM is given the text "The cat sat on the" and must determine the most likely next word. The model evaluates the existing words to calculate probabilities for all possible words that could follow. What fundamental task is the model performing to generate the next word? Select the best answer.

* **A)** Semantic context analysis
* **B)** Probabilistic vocabulary lookup
* **C)** Autoregressive token generation
* **D)** Conditional text infilling

**Correct Answer:** **C) Autoregressive token generation**

> **Explainer:** Autoregressive generation means the model predicts the next token in a sequence based on the tokens that have come before it. This is the core mechanism behind text completion.

---

### Question 3

A user submits the prompt "Write a short story about a robot who discovers music." For the model to process this request, it must first translate the text into a format that captures the semantic meaning of the words. Which of the following operations is responsible for converting the individual text units of the prompt into meaningful numerical vectors? Select the best answer.

* **A)** The embedding of each token into a high-dimensional vector space
* **B)** The calculation of attention weights across the entire prompt
* **C)** The application of positional encodings to the input sequence
* **D)** The tokenization of the prompt into a sequence of sub-word units

**Correct Answer:** **A) The embedding of each token into a high-dimensional vector space**

> **Explainer:** The embedding phase is where each token is mapped to a numerical vector (an embedding) that captures its semantic meaning, allowing the model to process it mathematically.

---

### Question 4

Two developers are using the same LLM. Developer A gives the prompt "Summarize this article." Developer B gives the prompt "Summarize this article for a 5th grader in three bullet points." Developer B gets a much more useful response. What does this difference in outcome primarily demonstrate? Select the best answer.

* **A)** The complexity of the source article is the main factor in determining the summary's quality.
* **B)** The specificity of the instructions directly guides the model to generate a more relevant output.
* **C)** The model's performance on the second query was improved by the context from the first.
* **D)** The model is better trained to handle structured tasks than open-ended requests.

**Correct Answer:** **B) The specificity of the instructions directly guides the model to generate a more relevant output.**

> **Explainer:** Providing specific constraints and context (such as target audience and format) in the prompt is crucial for guiding the model to produce a response that aligns with the user's specific needs.

---

### Question 5

A developer wants an LLM to generate Python code for a specific task. To guide the model, the developer provides two complete examples of similar functions before stating the request for the new function. What is the most precise term for this technique? Select the best answer.

* **A)** Zero-shot prompting
* **B)** Few-shot prompting
* **C)** Contextual prompting
* **D)** Instruction-based prompting

**Correct Answer:** **B) Few-shot prompting**

> **Explainer:** Few-shot prompting involves providing a few examples ("shots") of the desired input-output format within the prompt to guide the model's response for a new, similar task.

---

### Question 6

A user wants an LLM to draft an email but is unhappy with the overly formal tone of the first draft. In the next attempt, the user adds the instruction: "Write the email in a friendly and casual tone, as if you are talking to a colleague you know well." Which type of instruction did the user add to the prompt to achieve the desired change in the email's style? Select the best answer.

* **A)** A directive on how to structure the email's layout
* **B)** A command to focus on a specific subject matter
* **C)** An example sentence that demonstrates the preferred style
* **D)** Specifications that define the author's persona and voice

**Correct Answer:** **D) Specifications that define the author's persona and voice**

> **Explainer:** By instructing the model to be "friendly and casual" and to write "as if you are talking to a colleague," the user provided specific details about the persona and voice the model should adopt.

---

### Question 7

An analyst uses an LLM to extract data from unstructured reports. They notice the model sometimes misses key figures. The analyst experiments by adding a line to the prompt: "Pay close attention to any numbers mentioned with currency symbols or percentages." The results improve significantly. What does this successful experiment demonstrate? Select the best answer.

* **A)** The necessity of providing examples for complex data extraction tasks
* **B)** The significant impact of adding specific, targeted details to instructions
* **C)** The general principle that increasing a prompt's length improves model focus
* **D)** The model's specialized training on recognizing financial data patterns

**Correct Answer:** **B) The significant impact of adding specific, targeted details to instructions**

> **Explainer:** Making precise, iterative adjustments that clarify the task for the model can dramatically improve the quality of the output without needing more complex changes.

---

### Question 8

An AI engineer is describing their model to a stakeholder, explaining that it is built from many identical layers stacked together. Each layer processes the entire input sequence at once using a self-attention mechanism and a feed-forward network. This design of stacked, identical processing layers is the defining characteristic of which foundational model architecture? Select the best answer.

* **A)** The Generative Pre-trained (GPT) model family
* **B)** The Bidirectional Encoder (BERT) model family
* **C)** The Encoder-Decoder framework
* **D)** The Transformer architecture

**Correct Answer:** **D) The Transformer architecture**

> **Explainer:** The Transformer architecture is defined by its use of stacked, identical layers, each containing a self-attention mechanism and a feed-forward network. This is the foundational design for most modern LLMs.

---

### Question 9

A student is using an online chat interface powered by an LLM for the first time. The student types a question, "What is the capital of France?", and receives the answer, "The capital of France is Paris." This simple exchange represents the most fundamental pattern of using an LLM. What is this pattern? Select the best answer.

* **A)** Executing an internal knowledge retrieval process
* **B)** Tracking the session's state for a future query
* **C)** Triggering the model's text-completion algorithm
* **D)** Engaging in a prompt and response interaction

**Correct Answer:** **D) Engaging in a prompt and response interaction**

> **Explainer:** The fundamental interaction pattern for an LLM involves a user providing an input (a prompt) and the model generating an output (a response).

---

### Question 10

A software company has automated the first draft of its technical documentation by using an LLM, freeing up its engineers to focus on more complex coding tasks. This allows the company to produce documentation faster and more consistently. This use case is a direct example of LLMs' impact on what? Select the best answer.

* **A)** Elevating the quality and clarity of the final technical content
* **B)** Augmenting workforce productivity by handling repetitive language tasks
* **C)** Enhancing the end-user experience with better support materials
* **D)** Lowering direct operational costs related to content creation

**Correct Answer:** **B) Augmenting workforce productivity by handling repetitive language tasks**

> **Explainer:** By taking over a routine, language-based task (writing first drafts), the LLM directly increases the productivity of the engineers by allowing them to focus on higher-value work.
