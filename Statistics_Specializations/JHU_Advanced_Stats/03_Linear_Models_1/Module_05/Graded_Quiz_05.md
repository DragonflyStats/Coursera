## Graded Quiz 5: Least Squares Examples Quiz

### **Question 1**

**Consider two design matrices, let $J_{2n}$ be an $2n \times 1$ vector of ones, $X_1$ be a vector with the first $n$ entries are $1$ and the latter $n$ are $0$, and $X_2$ be a vector with the first $n$ entries as $0$ and the latter $n$ as $1$. Consider three design matrices $X = [J_{2n} \; X_1]$, $W = [J_{2n} \; X_2]$ and $Z = [X_1 \; X_2]$. Let $Y$ be an outcome vector. What can be said about the least squares fitted values ($\hat{Y}$) with design matrices $X, W$ and $Z$?**

* **Options:**
1. At least two will be unequal.
2. All three will be different.
3. Whether or not they are equal can't be determined from the information given.
4. All three will be equal.


* **Correct Answer:** **Option 4 — All three will be equal.**
* **Explainer:** Notice that $J_{2n} = X_1 + X_2$, which means $X = Z\begin{pmatrix}1 & 1\\1 & 0\end{pmatrix}$ and $W = Z\begin{pmatrix}1 & 0\\1 & 1\end{pmatrix}$ are both invertible linear transformations of $Z$. Because all three matrices span the exact same 2-dimensional column space, their orthogonal projection (hat) matrices are identical ($H_X = H_W = H_Z$), producing the exact same fitted values $\hat{Y}$ (group mean $\bar{Y}_1$ for the first $n$ rows and $\bar{Y}_2$ for the latter $n$ rows).

---

### **Question 2**

**Consider the setting of the previous two problems. What would the coefficient estimates be when the design matrix is $Z$?**

* **Options:**
1. $\bar{Y}_1$ and $\bar{Y}_2$
2. $\bar{Y}_1$ and $\bar{Y}_2 - \bar{Y}_1$
3. $\bar{Y}_1 - \bar{Y}_2$ and $\bar{Y}_2 - \bar{Y}_1$
4. $\bar{Y}_1 - \bar{Y}_2$ and $\bar{Y}_2$


* **Correct Answer:** **Option 1 — $\bar{Y}_1$ and $\bar{Y}_2$**
* **Explainer:** With $Z = [X_1 \; X_2]$ (cell-means parameterization with no separate intercept), the fitted model is $\hat{Y} = \hat{\beta}_1 X_1 + \hat{\beta}_2 X_2$, so $\hat{\beta}_1 = \bar{Y}_1$ for Group 1 and $\hat{\beta}_2 = \bar{Y}_2$ for Group 2.

---

### **Question 3**

**Consider the setting of the previous three problems. What would the coefficient estimates be when the design matrix is $X$?**

* **Options:**
1. $\bar{Y}_1$ and $\bar{Y}_2 - \bar{Y}_1$
2. $\bar{Y}_1$ and $\bar{Y}_2$
3. $\bar{Y}_1 - \bar{Y}_2$ and $\bar{Y}_2 - \bar{Y}_1$
4. $\bar{Y}_1 - \bar{Y}_2$ and $\bar{Y}_2$


* **Correct Answer:** **Option 4 — $\bar{Y}_1 - \bar{Y}_2$ and $\bar{Y}_2$**
* **Explainer:** For $X = [J_{2n} \; X_1]$, the fitted model is $\hat{Y} = \hat{\beta}_0 J_{2n} + \hat{\beta}_1 X_1$. For the latter $n$ entries ($X_1 = 0$), $\hat{Y} = \hat{\beta}_0 = \bar{Y}_2$; for the first $n$ entries ($X_1 = 1$), $\hat{Y} = \hat{\beta}_0 + \hat{\beta}_1 = \bar{Y}_1 \implies \hat{\beta}_1 = \bar{Y}_1 - \bar{Y}_2$. Thus $(\hat{\beta}_0, \hat{\beta}_1) = (\bar{Y}_2, \bar{Y}_1 - \bar{Y}_2)$, matching **$\bar{Y}_1 - \bar{Y}_2$ and $\bar{Y}_2$**.

---

### **Question 4**

**Consider the setting of the previous four problems. What would the coefficient estimates be when the design matrix is $W$?**

* **Options:**
1. $\bar{Y}_1 - \bar{Y}_2$ and $\bar{Y}_2$
2. $\bar{Y}_1$ and $\bar{Y}_2$
3. $\bar{Y}_1$ and $\bar{Y}_2 - \bar{Y}_1$
4. $\bar{Y}_1 - \bar{Y}_2$ and $\bar{Y}_2 - \bar{Y}_1$


* **Correct Answer:** **Option 3 — $\bar{Y}_1$ and $\bar{Y}_2 - \bar{Y}_1$**
* **Explainer:** For $W = [J_{2n} \; X_2]$, the fitted model is $\hat{Y} = \hat{\beta}_0 J_{2n} + \hat{\beta}_1 X_2$. When $X_2 = 0$ (Group 1), the intercept is $\hat{\beta}_0 = \bar{Y}_1$; when $X_2 = 1$ (Group 2), $\hat{\beta}_0 + \hat{\beta}_1 = \bar{Y}_2 \implies \hat{\beta}_1 = \bar{Y}_2 - \bar{Y}_1$.

---

### **Question 5**

**Consider the `mtcars` dataset. Fit a model that includes a group effect for `vs` and `wt` as predictors and `mpg` as the outcome. The `vs` variable is $1$ for V type engines and $0$ for straight. What is the estimate for the change in intercept for the `mpg` versus `wt` line going from `vs = 1` minus `vs = 0`? Fit the model without using `lm`.**

* **Options:**
1. `-4.4428`
2. `33.0042`
3. `3.154`


* **Correct Answer:** **Option 3 — `3.154**`
* **Explainer:** Solving the normal equations $\hat{\beta} = (X'X)^{-1}X'Y$ in R with `X <- cbind(1, mtcars$wt, mtcars$vs)` and `Y <- mtcars$mpg` yields $\hat{\beta}_0 = 33.0042$, $\hat{\beta}_{\text{wt}} = -4.4428$, and $\hat{\beta}_{\text{vs}} = \mathbf{3.1543}$. The coefficient on `vs` (`3.154`) directly represents the vertical intercept shift between `vs = 1` and `vs = 0`.

---

### **Question 6**

**Refer to the previous question. What is the estimated expected *decrease* in `mpg` per $1,000$ pound increase in weight? (Fit the model without using `lm`.)**

* **Options:**
1. `4.44 miles per gallon`
2. `4,442 miles per gallon`
3. `33.0042 miles per gallon`
4. `3.154 miles per gallon`


* **Correct Answer:** **Option 1 — `4.44 miles per gallon**`
* **Explainer:** Because `wt` in `mtcars` is measured in units of $1,000\text{ lbs}$ and its slope coefficient is $\hat{\beta}_{\text{wt}} = -4.4428$, each $1,000\text{-lb}$ increase in vehicle weight corresponds to an estimated **decrease** of **`4.44 miles per gallon`** (note that Option 2 has a comma making it four thousand four hundred forty-two).

---

### **Quick Answer Key**

| Q# | Position | Correct Answer |
| --- | --- | --- |
| **Q1** | **4th** | All three will be equal. |
| **Q2** | **1st** | $\bar{Y}_1$ and $\bar{Y}_2$ |
| **Q3** | **4th** | $\bar{Y}_1 - \bar{Y}_2$ and $\bar{Y}_2$ |
| **Q4** | **3rd** | $\bar{Y}_1$ and $\bar{Y}_2 - \bar{Y}_1$ |
| **Q5** | **3rd** | `3.154` |
| **Q6** | **1st** | `4.44 miles per gallon`

 |
