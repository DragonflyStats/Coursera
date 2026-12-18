Here is a structured review of the mathematical topics covered in this quiz (Questions 1–10), organized around the four core concepts you need to know for multivariate expectations, covariance operators, quadratic forms, and weighted least squares.

---

### **1. Linearity of Expectation for Random Vectors** *(Questions 1 & 2)*

For a random vector $X$, a constant matrix $A$, and a constant vector $b$ (with conformable dimensions), the expectation operator distributes linearly:


$$E[AX + b] = AE[X] + E[b] = AE[X] + b$$

* **Key rule:** Constant matrices pull straight out to the left without being transposed (transposing $A'$ only happens with variance/covariance).
* **Sample averages:** For any collection of random vectors $X_1, \dots, X_n$ with means $E[X_i] = \mu_i$, the expectation of the sample mean $\bar{X} = \frac{1}{n}\sum_{i=1}^n X_i$ is always:

$$E[\bar{X}] = \frac{1}{n}\sum_{i=1}^n \mu_i$$



This holds **regardless** of whether the vectors are independent or identically distributed (i.i.d.).

---

### **2. Variance–Covariance Matrices & Bilinearity** *(Questions 3, 4, 5, 6, 7 & 8)*

The multivariate covariance operator between random vectors $X$ (mean $\mu_x$) and $Y$ (mean $\mu_y$) is defined as:


$$C(X, Y) = E\left[(X - \mu_x)(Y - \mu_y)'\right]$$


From this definition follow the key algebraic identities tested in the quiz:

* **Alternative forms (centering & expansion):**

$$C(X, Y) = E[XY'] - \mu_x\mu_y' = E[XY'] - E[X]E[Y]'$$



Because $E[X - \mu_x] = 0$ and $E[Y - \mu_y] = 0$, you only need to center *one* of the vectors:

$$C(X, Y) = E[(X - \mu_x)Y'] = E[X(Y - \mu_y)']$$


* **Transpose symmetry:** Reversing the order of a covariance matrix transposes it:

$$C(X, Y)' = C(Y, X)$$


* **Bilinearity (sums & constants):** Covariance is linear in both arguments separately. For constant matrices $A$ and $B$:

$$C(X_1 + X_2, Y) = C(X_1, Y) + C(X_2, Y)$$


$$C(AX, BY) = AC(X, Y)B' = C(BY, AX)'$$



*(Note that $C(-X_2, Y) = -C(X_2, Y)$, so $C(X_1, Y) - C(-X_2, Y) = C(X_1, Y) + C(X_2, Y)$.)*
* **Affine transformation of variance:** Since $\text{Var}(X) = C(X, X)$ and shifting by a constant vector $b$ does not change spread:

$$\text{Var}(AX + b) = \text{Var}(AX) = A\,\text{Var}(X)\,A'$$


* **Variance of the sample mean (independence case):** If $X_1, \dots, X_n$ are **independent** with common variance $\text{Var}(X_i) = \Sigma$, all cross-covariances are $0$ and the scalar $\frac{1}{n}$ squares when pulled out:

$$\text{Var}(\bar{X}) = \frac{1}{n^2}\sum_{i=1}^n \text{Var}(X_i) = \frac{1}{n}\Sigma$$



---

### **3. Expectations of Inner Products & the Trace Trick** *(Question 9)*

Be careful to distinguish between the **outer product** $XX'$ (a $p \times p$ matrix) and the **inner product** $X'X$ (a $1 \times 1$ scalar):

* **Outer product:**

$$E[XX'] = \Sigma + \mu\mu'$$


* **Inner product (using the trace trick):** Because a scalar equals its own trace and $\text{Tr}(AB) = \text{Tr}(BA)$, we can swap the order inside the trace and move $E[\cdot]$ inside:

$$E[X'X] = E[\text{Tr}(X'X)] = E[\text{Tr}(XX')] = \text{Tr}(E[XX']) = \text{Tr}(\Sigma + \mu\mu') = \text{Tr}(\Sigma) + \mu'\mu$$



---

### **4. Generalized / Weighted Least Squares (WLS/GLS) Estimator** *(Question 10)*

Given a linear model $E[Y] = x\beta$ with $\text{Var}(Y) = \Sigma$, and a square, symmetric, invertible weight matrix $w$, the estimator is:


$$\hat{\beta}(w) = (x'wx)^{-1}x'wY$$

* **Always unbiased:** For *any* valid symmetric invertible $w$, the factor cancels out:

$$E[\hat{\beta}(w)] = (x'wx)^{-1}x'w(x\beta) = \beta$$


* **General sandwich variance:** Applying $\text{Var}(AY) = A\Sigma A'$ with $A = (x'wx)^{-1}x'w$ and symmetry $w' = w$:

$$\text{Var}(\hat{\beta}(w)) = (x'wx)^{-1}x'w\,\Sigma\,wx(x'wx)^{-1}$$


* **Special Case 1 — GLS ($w = \Sigma^{-1}$):** When weights equal the inverse covariance matrix, the middle terms simplify to:

$$\text{Var}(\hat{\beta}(\Sigma^{-1})) = (x'\Sigma^{-1}x)^{-1}$$


* **Special Case 2 — OLS ($w = aI$, $a \neq 0$):** Any non-zero scalar multiple of the identity matrix cancels out, recovering the Ordinary Least Squares estimator:

$$\hat{\beta}(aI) = (x'x)^{-1}x'Y$$



*(Note: The familiar formula $\text{Var}(\hat{\beta}) = (x'x)^{-1}\sigma^2$ only holds when both $w = aI$ and $\Sigma = \sigma^2 I$.)*

---

### **Quick Formula Cheat Sheet**

| Concept | Formula |
| --- | --- |
| Expectation of affine transform | $E[AX + b] = AE[X] + b$ |
| Variance of affine transform | $\text{Var}(AX + b) = A\,\text{Var}(X)\,A'$ |
| Covariance of transforms | $C(AX, BY) = AC(X, Y)B'$ |
| Covariance transpose | $C(X, Y)' = C(Y, X)$ |
| Expected inner product | $E[X'X] = \text{Tr}(E[XX']) = \mu'\mu + \text{Tr}(\Sigma)$ |
| WLS/GLS variance | $\text{Var}(\hat{\beta}(w)) = (x'wx)^{-1}x'w\Sigma wx(x'wx)^{-1}$ |
| Optimal GLS variance ($w = \Sigma^{-1}$) | $\text{Var}(\hat{\beta}(\Sigma^{-1})) = (x'\Sigma^{-1}x)^{-1}$ |
