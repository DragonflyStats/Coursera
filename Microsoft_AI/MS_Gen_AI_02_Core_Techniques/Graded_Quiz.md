Here is the complete **10-question Autoregressive Models, Decoding & Hyperparameter Tuning Quiz**, updated with the correct answer and a short explainer for each question:

---

### Question 1

A product review generator chooses each next word in a review based on all previous words. What modeling approach does this reflect? Select the best answer.

* **A.** Predicting a word based on its semantic similarity to a central product theme.
* **B.** Generating all words in the review from a high-level product summary.
* **C.** Selecting the next word based on its overall frequency in the training data.
* **D.** Conditioning the generation of each word on the sequence of preceding words.
* **Correct Answer:** **D**
* **Explainer:** Autoregressive language generation predicts each subsequent token conditioned directly on the exact sequence of previously generated tokens.

---

### Question 2

A chatbot produces conversation responses where every reply depends on what was previously said in the discussion. What modeling characteristic enables this performance? Select the best answer.

* **A.** Matching user input to a database of predefined question answer pairs.
* **B.** Creating each response based on the full sequence of the earlier conversation.
* **C.** Extracting key entities from the dialogue to form a query for a knowledge base.
* **D.** Generating an entire conversation script from a single initial prompt.
* **Correct Answer:** **B**
* **Explainer:** Multi-turn conversational coherence relies on passing the full preceding dialogue history in the context window so every new reply is conditioned on prior messages.

---

### Question 3

A travel company is using an autoregressive model to instantly translate a traveler's spoken English into Japanese. The model takes the full English sentence as the starting sequence and then produces the Japanese sentence. In the context of this translation task, what does the autoregressive model's core job of "next-token prediction" refer to? Select the best answer.

* **A.** Determining whether the original English sentence should be broken down into two or more separate translated segments.
* **B.** Predicting the single external factor (like a change in user volume) that will impact the service's speed.
* **C.** Calculating the probability of the entire Japanese sentence being accurate before generation begins.
* **D.** Calculating the single most likely Japanese word or subword that should follow the preceding Japanese sequence.
* **Correct Answer:** **D**
* **Explainer:** During autoregressive translation, the model generates output step by step—selecting the single most likely next Japanese token given the source sentence and previously generated Japanese tokens.

---

### Question 4

A law firm is using an autoregressive Large Language Model (LLM) to draft legal disclaimers for client documents. The primary requirement is that the generated text must be absolutely consistent, highly predictable, and use the most conventional, standard legal phrasing to avoid any ambiguity or risk. To achieve this specific behavior, which adjustment should the law firm make to the model's temperature control parameter, and why? Select the best answer.

* **A.** Set the temperature to the maximum possible value, as this forces the model to strictly adhere to the patterns it learned during its initial training.
* **B.** Set the temperature to 0.5 (Mid-Range) to balance fluency and accuracy, which is ideal for all professional documentation.
* **C.** Set the temperature to 1.5 (High) to ensure the model produces creative and unique legal phrasing that minimizes future liability.
* **D.** Set the temperature to a value near 0 (Low) to make the model behave conservatively and select only the most statistically probable and predictable tokens.
* **Correct Answer:** **D**
* **Explainer:** Setting **temperature** near `0` sharpens the probability distribution so the model deterministically favors the highest-probability, conventional tokens—ideal for predictable, low-risk legal text.

---

### Question 5

A user wants to forecast the next hour’s website visits using Azure AI Foundry. What method should be chosen to apply an autoregressive model for this task? Select the best answer.

* **A.** Aggregating hourly data into daily averages to simplify the input sequence.
* **B.** Incorporating seasonal components by using data from the same hour on preceding days.
* **C.** Integrating external feature data, such as marketing events, to enrich the model's input.
* **D.** Arranging historical hourly data into a continuous time-ordered sequence for model training.
* **Correct Answer:** **D**
* **Explainer:** Autoregressive time-series forecasting models learn temporal dependencies by predicting future values from past observations arranged in a continuous, chronologically ordered sequence.

---

### Question 6

A health researcher wants to use Azure AI Foundry to forecast daily patient visits with an autoregressive model. What must the training data reflect? Select the best answer.

* **A.** An aggregate count of total patient visits over the entire historical period.
* **B.** A feature set combining daily visit counts with regional demographic information.
* **C.** A time series containing historical daily visit counts arranged in chronological order.
* **D.** A record of daily visit counts sorted by volume to identify outlier days.
* **Correct Answer:** **C**
* **Explainer:** An autoregressive forecasting model requires historical observations structured as an ordered chronological time series (e.g., daily patient counts in date order).

---

### Question 7

An AI engineer is developing a model to summarize lengthy corporate legal filings, which often contain crucial cross-references (e.g., "See Section A for the definition of "liability" mentioned on page 50"). The engineer chooses the Transformer architecture over an older sequential model (like an LSTM). Which feature of the Transformer architecture provides the direct technical benefit of being able to instantly connect the word "liability" on page 50 with its definition in "Section A" on page 1? Select the best answer.

* **A.** Model Scaling, which ensures the neural network has a greater total number of parameters.
* **B.** The sequential, autoregressive nature of prediction, where each token depends on the previous one.
* **C.** Temperature Scaling, which forces the model to select the most deterministic and predictable tokens.
* **D.** Self-Attention, which allows the model to compute relationships between all tokens in the context window simultaneously.
* **Correct Answer:** **D**
* **Explainer:** The Transformer's **self-attention mechanism** computes pairwise attention weights across every token in the context window simultaneously, directly connecting distant references across long documents.



---

### Question 8

A scientist is using a new autoregressive model for code generation. They notice that when the model is set to a beam width of 1, it frequently stops exploring potentially good code sequences early, resulting in a syntactically correct but functionally weak output.

What action will most likely address this problem by allowing the model to find a more globally optimal sequence? Select the best answer.

* **A.** Increase the temperature setting for the output probability distribution.
* **B.** Increase the beam width to a higher value (e.g., 3 or 5).
* **C.** Apply a higher repetition penalty to the generated tokens.
* **D.** Decrease the beam width from 1 to 0.
* **Correct Answer:** **B**
* **Explainer:** A beam width of `1` reduces beam search to greedy decoding. Increasing beam width (e.g., to `3` or `5`) tracks multiple candidate hypotheses in parallel to find a higher-scoring global sequence.



---

### Question 9

A fintech application that predicts stock trends is accurate but is consistently too slow to catch fast-moving market changes. The engineering team suspects the current sequence length hyperparameter is the cause. What is the most efficient strategy for the team to find the optimal balance of speed and accuracy? Select the best answer.

* **A.** Apply model pruning to remove unnecessary connections, which will automatically adjust the sequence length.
* **B.** Use automated tuning tools, such as Azure’s HyperDrive, to systematically run and manage trials to find the optimal parameter.
* **C.** Increase the size of the training dataset with more historical data to allow the model to learn faster.
* **D.** Manually test every possible combination of sequence length settings to guarantee they find the absolute best setting.
* **Correct Answer:** **B**
* **Explainer:** **Azure Machine Learning HyperDrive** automates hyperparameter sweeps across defined search spaces (such as sequence length) to find the optimal balance between speed and accuracy.



---

### Question 10

A company provides a live e-commerce chatbot where the primary objective is low latency to ensure a positive user experience. To achieve sub-second response times, the engineering team chooses to use a simple, greedy search. What is the necessary trade-off the company must accept by prioritizing speed through this simple search method? Select the best answer.

* **A.** The model's output will show a higher degree of alignment with the source text or prompt.
* **B.** The operational cost for the model will be much higher due to the increased computational demands of the fast search.
* **C.** The model's responses may occasionally be slightly less polished or fluent than if a wider search algorithm were used.
* **D.** The responses will become highly creative and diverse, leading to unpredictable suggestions.
* **Correct Answer:** **C**
* **Explainer:** **Greedy search** achieves minimal latency by choosing only the single highest-probability token at each step, but sacrificing broader sequence exploration can occasionally produce slightly less fluent phrasing than beam search.
