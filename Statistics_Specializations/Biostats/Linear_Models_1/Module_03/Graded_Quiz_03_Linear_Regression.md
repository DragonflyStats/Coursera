### **Question 1**

**Consider linear regression for a response, $Y$ and predictor, $X$. Let $e = Y - \hat{\beta}_0 - \hat{\beta}_1 X$ be the residuals. The residuals must satisfy $\langle e, h(X) \rangle = 0$ for any function $h : \mathbb{R}^n \rightarrow \mathbb{R}^n$.**

* **Options:**
1. False
2. True


* **Correct Answer:** **Option 1 — False**
* **Explainer:** In ordinary least squares linear regression, the normal equations only guarantee that the residual vector $e$ is orthogonal to the column space spanned by the intercept and $X$ (i.e., $\langle e, \mathbf{1} \rangle = 0$ and $\langle e, X \rangle = 0$). It is not orthogonal to arbitrary nonlinear functions $h(X)$ such as $X^2$.

---

### **Question 2**

**Consider linear regression for a response, $Y$ and predictor, $X$. Let $e = Y - \beta_0 - \hat{\beta}_1 X$ be the residuals. The residuals must satisfy $\langle e, X \rangle = \langle e, J_n \rangle = 0$**

* **Options:**
1. True
2. False


* **Correct Answer:** **Option 1 — True**
* **Explainer:** Differentiating the least squares objective with respect to the intercept and slope yields the two normal equations $\sum e_i = \langle e, J_n \rangle = 0$ and $\sum e_i X_i = \langle e, X \rangle = 0$ (where $J_n$ is the $n \times 1$ vector of ones).

---

### **Question 3**

**Let $X_i$ be a predictor and $Y_i$ be a response. Let $\tilde{X}_i = (X_i - \bar{X})/S_x$ and $\tilde{Y}_i = (Y_i - \bar{Y})/S_y$ where $S_X$ is the standard deviation of the $X_i$ and $S_Y$ is the standard deviation of the $Y_i$. Consider fitting a linear model where $\tilde{Y}_i = \beta_0 + \beta_1 \tilde{X}_i + \epsilon_i$. What can be said about the estimates of $\beta_0$ and $\beta_1$? (Check all that apply.)**

* **Options:**
1. The estimate of $\beta_1$ will be the correlation between the $X_i$ and $Y_i$
2. The fitted line, $(\hat{\beta}_0, \hat{\beta}_1)$ will pass through $(\bar{X}, \bar{Y})$.
3. The fitted slope will be the correlation of the $X_i$ and $Y_i$ times $S_Y / S_X$.
4. The estimate of $\beta_0$ will be 0.


* **Correct Answers:** **Option 1 and Option 4**
* **The estimate of $\beta_1$ will be the correlation between the $X_i$ and $Y_i$**
* **The estimate of $\beta_0$ will be 0.**


* **Explainer:** Both $\tilde{X}$ and $\tilde{Y}$ are centered at mean $0$ and scaled to standard deviation $1$. Because the OLS line passes through the sample means $(\bar{\tilde{X}}, \bar{\tilde{Y}}) = (0, 0)$, $\hat{\beta}_0 = 0$; and because $S_{\tilde{X}} = S_{\tilde{Y}} = 1$, the slope simplifies to $\hat{\beta}_1 = \text{Cor}(X, Y) \cdot \frac{1}{1} = \text{Cor}(X, Y)$.

---

### **Question 4**

**Take the `mtcars` data set and fit a model with `hp` as the outcome and `wt` as the predictor in a linear regression model. Predict the `hp` for a 3,000 pound car.**

* **Options:**
1. `119.12`
2. `130.89`
3. `136.66`


* **Correct Answer:** **Option 3 — `136.66**`
* **Explainer:** In `mtcars`, `wt` is recorded in thousands of pounds, so a $3,000\text{-lb}$ car corresponds to `wt = 3`. Fitting `lm(hp ~ wt, data = mtcars)` gives $\hat{\beta}_0 = -1.8209$ and $\hat{\beta}_1 = 46.16005$, yielding $\widehat{\text{hp}} = -1.8209 + 46.16005(3) = 136.659 \approx \mathbf{136.66}$.

---

### **Question 5**

**Consider two vectors, $Y$ and $X$. The standard deviation of $Y$ is twice that of $X$. Consider dividing the linear regression estimate treating $Y$ as a response and $X$ as a predictor by the one with $X$ as a response and $Y$ as a predictor. What would that value be?**

* **Options:**
1. It can not be determined from the information given
2. `2`
3. `0.25`
4. `4`
5. `0.5`


* **Correct Answer:** **Option 4 — `4**`
* **Explainer:** The slope of $Y$ on $X$ is $\hat{\beta}_{Y\vert{}X} = r \frac{S_Y}{S_X}$, and the slope of $X$ on $Y$ is $\hat{\beta}_{X\vert{}Y} = r \frac{S_X}{S_Y}$. Dividing the two cancels the correlation $r$ and gives $\frac{\hat{\beta}_{Y\vert{}X}}{\hat{\beta}_{X\vert{}Y}} = \left(\frac{S_Y}{S_X}\right)^2 = 2^2 = \mathbf{4}$.

---

### **Question 6**

**Suppose vectors $X$ and $Y$ have been scaled to have standard deviations 1. (However, they have not been mean centered). Imagine further that $\langle X, Y \rangle = 0$. What is the linear regression slope estimate?**

* **Options:**
1. $-n\bar{X}\bar{Y}/(n - 1)$
2. `0`
3. It can't be ascertained from the information given


* **Correct Answer:** **Option 1 — $-n\bar{X}\bar{Y}/(n - 1)$**
* **Explainer:** Since $S_X = S_Y = 1$, the OLS slope equals the sample covariance:

$$\hat{\beta}_1 = \frac{1}{n-1}\sum_{i=1}^n (X_i - \bar{X})(Y_i - \bar{Y}) = \frac{\langle X, Y \rangle - n\bar{X}\bar{Y}}{n - 1} = \frac{0 - n\bar{X}\bar{Y}}{n - 1} = -\frac{n\bar{X}\bar{Y}}{n - 1}$$



---

### **Quick Answer Key**

| Question | Position | Correct Answer(s) |
| --- | --- | --- |
| **Q1** | **1st** | False |
| **Q2** | **1st** | True |
| **Q3** | **1st & 4th** | The estimate of $\beta_1$ will be the correlation between the $X_i$ and $Y_i$; The estimate of $\beta_0$ will be 0. |
| **Q4** | **3rd** | `136.66` |
| **Q5** | **4th** | `4` |
| **Q6** | **1st** | $-n\bar{X}\bar{Y}/(n - 1)$

 |
