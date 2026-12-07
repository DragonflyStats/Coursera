Here are the exact answers, option orderings, and brief explanations for the **SpaceX Machine Learning Prediction** lab quiz:

---

### **Question 1**

**How many records were there in the test sample?**

* **Correct Answer:** **18**
* **Explanation:** The SpaceX Falcon 9 dataset contains **90** total records, and splitting the dataset with `train_test_split(..., test_size=0.2, random_state=2)` allocates $20\%$ of the records ($90 \times 0.20 = \mathbf{18}$) to the held-out test set (`X_test`, `Y_test`).



---

### **Question 2**

**For Support Vector Machines, what kernel has the best result on the validation dataset.**

* **Options:**
* **A** *(1st)* — `rbf`
* **B** *(2nd)* — `linear`
* **C** *(3rd)* — `sigmoid`


* **Correct Answer:** **C *(3rd option)* — `sigmoid**`
* **Explanation:** Running `GridSearchCV` on the SVM classifier (`svm_cv.best_params_`) with `random_state=2` yields `{'C': 1.0, 'gamma': 0.03162277660168379, 'kernel': 'sigmoid'}` with the highest validation cross-validation accuracy (`0.8482`).



---

### **Question 3**

**After selecting the best hyperparameters for the decision tree classifier using the validation data, what was the accuracy achieved on the test data.**
*(Please input the value obtained when you run the code for the first time.)*

* **Options:**
* **A** *(1st)* — `83.33%`
* **B** *(2nd)* — `73.33%`
* **C** *(3rd)* — `93.33%`


* **Correct Answer:** **A *(1st option)* — `83.33%**`
* **Explanation:** Evaluating the tuned Decision Tree classifier on the 18-record test set (`tree_cv.score(X_test, Y_test)`) correctly classifies 15 out of 18 launches ($15 / 18 = 0.8333 \rightarrow \mathbf{83.33\%}$).



---

### **Quick Answer Key**

| Question | Option / Entry | Correct Answer |
| --- | --- | --- |
| **Q1** | *Text Entry* | **18** |
| **Q2** | **C** *(3rd)* | **`sigmoid`** |
| **Q3** | **A** *(1st)* | **`83.33%`** |

**Compact Sequence:** `1: 18 | 2: C (sigmoid) | 3: A (83.33%)`
