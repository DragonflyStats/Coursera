### Extracted Questions & Options (A–D)

**1. Which of the following best defines how a bag-of-words model encodes a document? (1 point)**

* **A.** Uses a unique vector for pronunciation.
* **B.** Assigns fixed embeddings to unknown tokens
* **C.** Increases the vocabulary size by token length.
* **D.** Aggregates one-hot encoded vectors of all tokens.

**2. Imagine your model shows an output tensor $[0.1, 0.7, 0.2]$ for a news article. How is the argmax function helpful in this scenario? (1 point)**

* **A.** Normalize the values to sum to one
* **B.** Apply dropout to minimize overfitting
* **C.** Create embeddings for each label class
* **D.** Pick index one as the predicted category

**3. While training a document classification model in PyTorch, you want to ensure the model's parameters are adjusted effectively during training. Which step directly contributes to reducing the model's loss by changing its parameters? (1 point)**

* **A.** Pass inputs through embedding layers
* **B.** Apply backpropagation using the computed loss
* **C.** Initialize cross-entropy as the loss function
* **D.** Convert labels into one-hot encoded format

**4. A developer wants to set up a data loader but forgets to shuffle the training dataset while defining the loop. Which of the following will be the potential issue arising in this scenario? (1 point)**

* **A.** The gradient descent may converge to a suboptimal local minimum.
* **B.** The model may skip validation in the training dataset.
* **C.** The batch size will dynamically increase over time.
* **D.** The model will overfit the training data due to early stopping.

**5. What is the correct way to define a context vector in a neural N-gram language model? (1 point)**

* **A.** Stack activation outputs from the output layer.
* **B.** Compute the average word embeddings in a sentence
* **C.** Use the product of context size and vocabulary size.
* **D.** Use a single softmax layer over the entire sentence

**6. You're training a neural n-gram model. Which performance metric should you monitor during each epoch to evaluate model learning? (1 point)**

* **A.** Prediction
* **B.** Context
* **C.** Accuracy
* **D.** Loss



---

### Answer Key

| Question | Correct Option | Answer & Explanation |
| --- | --- | --- |
| **1** | **D** | **Aggregates one-hot encoded vectors of all tokens** — A bag-of-words representation sums or averages the one-hot vectors of all words in a document into a single fixed-length vector. |
| **2** | **D** | **Pick index one as the predicted category** — In zero-based indexing, the maximum value in $[0.1, 0.7, 0.2]$ is $0.7$, which sits at index `1`. |
| **3** | **B** | **Apply backpropagation using the computed loss** — Backpropagation computes gradients of the loss with respect to model parameters so the optimizer can update them. |
| **4** | **A** | **The gradient descent may converge to a suboptimal local minimum** — Without shuffling, ordered batches introduce systematic gradient bias across iterations, harming convergence. |
| **5** | **C** | **Use the product of context size and vocabulary size** — Concatenating $C$ one-hot context vectors (each of length $V$) yields an input context vector of dimension $C \times V$. |
| **6** | **D** | **Loss** — Tracking training/validation loss across epochs directly measures whether the neural language model is minimizing prediction error as it learns. |
