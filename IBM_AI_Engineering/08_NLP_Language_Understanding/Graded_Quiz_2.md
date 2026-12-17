Here are all 6 questions with the options labeled **A, B, C, and D**, the correct option indicated, and a short explainer for each:

---

### **Question 1**

**In the sentence “she loves watching football”, using the Word2Vec CBOW model with a window size of 1, what are the context words and the target word at position t = 2? Positions are counted from t = 0 (“she” is at t = 0).**

* **A.** Context: she, watching; Target word: loves
* **B.** Context: loves, watching; Target word: she, football
* **C.** Context: she, football; Target word: loves, watching
* **D.** Context: loves, football; Target word: watching
* **Correct Option:** **D** — *Context: loves, football; Target word: watching*
* **Explainer:** Using 0-based indexing, `t = 0` is "she", `t = 1` is "loves", `t = 2` is "watching", and `t = 3` is "football". With a window size of 1 around `t = 2`, the surrounding context words are at `t = 1` ("loves") and `t = 3` ("football"), which CBOW uses to predict the center target word "watching".

---

### **Question 2**

**Which of the following best describes how the skip-gram model functions compared to the Continuous Bag of Words (CBOW) model?**

* **A.** It uses all sentences to predict word embeddings.
* **B.** It uses various context words to predict a missing target word.
* **C.** It uses a target word to predict surrounding context words.
* **D.** It predicts the next and previous sentences from a center word.
* **Correct Option:** **C** — *It uses a target word to predict surrounding context words.*
* **Explainer:** Skip-gram is the inverse of CBOW: while CBOW takes surrounding context words to predict a center target word, Skip-gram takes a single target word and predicts its surrounding context words.

---

### **Question 3**

**Which generative AI model matches the description below?**
*“It is a type of artificial neural network that uses sequential or time series data. It is designed to remember past information.”*

* **A.** Feedforward neural network
* **B.** Generative adversarial networks (GANs)
* **C.** Recurrent neural networks (RNNs)
* **D.** Word2vec’s neural network
* **Correct Option:** **C** — *Recurrent neural networks (RNNs)*
* **Explainer:** RNNs are built for sequential and time-series data because they maintain internal hidden states that carry information forward from previous time steps, allowing them to remember past context.

---

### **Question 4**

**You are training a sequence-to-sequence encoder-decoder model. Which action occurs at the decoder’s first time step?**

* **A.** The decoder initializes with the beginning of sequence (BOS) token.
* **B.** The decoder receives the last encoder output as the next word.
* **C.** The decoder samples output tokens using beam search.
* **D.** The decoder predicts the entire output at one go.
* **Correct Option:** **A** — *The decoder initializes with the beginning of sequence (BOS) token.*
* **Explainer:** At its first time step, the decoder takes in the special `<BOS>` (beginning-of-sequence) token alongside the encoder's final hidden state/context vector to kick off sequence generation.

---

### **Question 5**

**In an encoder-decoder RNN architecture, how is the output sequence typically generated during translation?**

* **A.** The decoder generates it one token at a time
* **B.** The encoder predicts the complete output
* **C.** The decoder repeats the same tokens
* **D.** The model merges input and output vectors
* **Correct Option:** **A** — *The decoder generates it one token at a time*
* **Explainer:** The decoder operates autoregressively during translation, predicting one token per time step and feeding each generated token back into the next step until it outputs an end-of-sequence (`<EOS>`) token.

---

### **Question 6**

**How is perplexity typically computed for evaluating a language model?**

* **A.** It divides the vocabulary size by the number of predicted tokens.
* **B.** It averages the squared error of predicted and actual words.
* **C.** It applies the exponential function to the average cross-entropy loss.
* **D.** It multiplies all predicted probabilities for each sequence.
* **Correct Option:** **C** — *It applies the exponential function to the average cross-entropy loss.*
* **Explainer:** Perplexity is calculated as $\text{PPL} = \exp\left(\text{average cross-entropy loss}\right) = \exp\left(\frac{1}{N} \sum_{i=1}^{N} -\log P(w_i \mid w_{<i})\right)$, measuring how well the model predicts a sample sequence (lower perplexity indicates better prediction).
