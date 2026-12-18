Here is the complete quiz with every option, the correct answer(s), and an explanation for each question.

---

### **Question 1**

**Let $X$ be a multivariate random vector and $A$ and $b$ be a constant matrix and vector respectively. What is true about $E[AX + b]$? (Assume the dimensions agree, check all that apply.)**

* A. $E[AX] + b$
* B. $AE[X] + b$
* C. $AE[X]A' + bb'$
* D. $AE[X]A' + b$
* E. $AE[X] + E[b]$



**Correct Answers:** **A, B, and E** ($E[AX] + b$, $AE[X] + b$, and $AE[X] + E[b]$)

**Explainer:** Expectation is a linear operator. Constant matrices can be pulled outside the expectation ($E[AX] = AE[X]$), and the expectation of a constant vector is itself ($E[b] = b$). Therefore:


$$E[AX + b] = E[AX] + E[b] = E[AX] + b = AE[X] + b$$


Options C and D are incorrect because transposing $A$ on the right ($A \cdot A'$) applies to *variance/covariance* matrices, not expectations.

---

### **Question 2**

**Let $X_1 \dots X_n$ all be $p \times 1$ vectors, not necessarily independent. Let $E[X_i] = \mu_i$. Let $\bar{X}$ be the elementwise average of the $\{X_i\}$ (i.e. $\frac{1}{n}\sum_{i=1}^n X_i$). What is $E[\bar{X}]$. (Check all that apply.)**

* A. The elementwise average of the $\mu_i$.
* B. It can't be determined since the $X_i$ aren't iid.
* C. $\frac{1}{n}\sum_{i=1}^n \mu_i$
* D. It can't be determined since the $X_i$ aren't identically distributed.



**Correct Answers:** **A and C** (The elementwise average of the $\mu_i$, and $\frac{1}{n}\sum_{i=1}^n \mu_i$)

**Explainer:** Linearity of expectation holds regardless of whether the random vectors are independent or identically distributed. Pulling the constant $\frac{1}{n}$ and the summation outside the expectation gives:


$$E[\bar{X}] = E\left[\frac{1}{n}\sum_{i=1}^n X_i\right] = \frac{1}{n}\sum_{i=1}^n E[X_i] = \frac{1}{n}\sum_{i=1}^n \mu_i$$


which is simply the elementwise average of the mean vectors $\mu_i$.

---

### **Question 3**

**$\text{Var}(AX + b)$ is equal to what (check all that apply)?**

* A. $A\text{Var}(X)A'$
* B. $A\text{Var}(X)$
* C. $A\text{Var}(X)A' + bb'$
* D. $\text{Var}(AX)$
* E. $A\text{Var}(X) + b$



**Correct Answers:** **A and D** ($A\text{Var}(X)A'$ and $\text{Var}(AX)$)

**Explainer:** Adding a constant vector $b$ shifts the entire distribution without changing its spread, so $\text{Var}(AX + b) = \text{Var}(AX)$. When factoring a constant matrix $A$ out of a multivariate covariance matrix, it multiplies on the left by $A$ and on the right by its transpose $A'$:


$$\text{Var}(AX + b) = \text{Var}(AX) = A\text{Var}(X)A'$$

---

### **Question 4**

**Let $C(X, Y) = E[(X - \mu_x)(Y - \mu_y)']$ be the multivariate covariance operator for (not necessarily equal dimensional) vectors $X$ and $Y$ with means $E[X] = \mu_x$ and $E[Y] = \mu_y$. What is $C(X, Y)$ equal to (check all that apply)?**

* A. $E[(X - \mu_x)Y']$
* B. $E[XY']$
* C. $E[X(Y - \mu_y)']$
* D. $E[XY'] - \mu_x\mu_y'$
* E. $E[XY'] - E[X]E[Y]'$
* F. $\mu_x\mu_y'$



**Correct Answers:** **A, C, D, and E** ($E[(X - \mu_x)Y']$, $E[X(Y - \mu_y)']$, $E[XY'] - \mu_x\mu_y'$, and $E[XY'] - E[X]E[Y]'$)

**Explainer:** Expanding the definition gives:


$$E[(X - \mu_x)(Y - \mu_y)'] = E[XY' - X\mu_y' - \mu_x Y' + \mu_x\mu_y'] = E[XY'] - \mu_x\mu_y' = E[XY'] - E[X]E[Y]'$$


Furthermore, because $E[X - \mu_x] = 0$ and $E[Y - \mu_y] = 0$, the cross terms $E[(X - \mu_x)\mu_y']$ and $E[\mu_x(Y - \mu_y)']$ both equal $0$. That means centering *just one* of the two vectors still yields the exact same covariance:


$$E[(X - \mu_x)Y'] = E[X(Y - \mu_y)'] = C(X, Y)$$

---

### **Question 5**

**Let $X_1 \dots X_n$ all be $p \times 1$ independent vectors. Let $E[X_i] = \mu_i$ and $\text{Var}(X_i) = \Sigma$. Let $\bar{X}$ be the elementwise average of the $\{X_i\}$ (i.e. $\frac{1}{n}\sum_{i=1}^n X_i$). What is $\text{Var}(\bar{X})$ (check all that apply)?**

* A. $\Sigma$
* B. It can't be determined from the information given.
* C. $\frac{1}{n^2}\Sigma$
* D. $\frac{1}{n^2}\sum_{i=1}^n \text{Var}(X_i)$
* E. $\frac{1}{n}\Sigma$



**Correct Answers:** **D and E** ($\frac{1}{n^2}\sum_{i=1}^n \text{Var}(X_i)$ and $\frac{1}{n}\Sigma$)

**Explainer:** Factoring out the scalar $\frac{1}{n}$ from the variance squares it to $\frac{1}{n^2}$. Because $X_1, \dots, X_n$ are **independent**, all cross-covariance terms $C(X_i, X_j)$ for $i \neq j$ are $0$, so the variance of the sum equals the sum of the variances:


$$\text{Var}(\bar{X}) = \text{Var}\left(\frac{1}{n}\sum_{i=1}^n X_i\right) = \frac{1}{n^2}\sum_{i=1}^n \text{Var}(X_i) = \frac{1}{n^2}(n\Sigma) = \frac{1}{n}\Sigma$$

---

### **Question 6**

**Let $X_1$ and $X_2$ be equi-dimensional random vectors and let $Y$ be another random vector. What is $C(X_1 + X_2, Y)$ equal to (check all that apply)?**

* A. $C(X_1, X_2) + C(X_1, Y) + C(X_2, Y).$
* B. $C(X_1, Y) - C(-X_2, Y)$
* C. $C(X_1, Y) + C(X_2, Y)$
* D. Nothing can be determined from the information given.



**Correct Answers:** **B and C** ($C(X_1, Y) - C(-X_2, Y)$ and $C(X_1, Y) + C(X_2, Y)$)

**Explainer:** The covariance operator is **bilinear** (linear in each argument separately), so:


$$C(X_1 + X_2, Y) = C(X_1, Y) + C(X_2, Y)$$


Since pulling out a negative sign gives $C(-X_2, Y) = -C(X_2, Y)$, subtracting it is identical to adding $C(X_2, Y)$:


$$C(X_1, Y) - C(-X_2, Y) = C(X_1, Y) + C(X_2, Y)$$

---

### **Question 7**

**What is the transpose of $C(X, Y)$?**

* A. $C(X, Y)$
* B. It doesn't have any relevant other form than $C(X, Y)'$
* C. $C(Y, X)$



**Correct Answer:** **C** ($C(Y, X)$)

**Explainer:** Using the property $(UV)' = V'U'$ inside the expectation:


$$C(X, Y)' = E\left[\big((X - \mu_x)(Y - \mu_y)'\big)'\right] = E\left[(Y - \mu_y)(X - \mu_x)'\right] = C(Y, X)$$

---

### **Question 8**

**Let $A$ and $B$ be constant matrices of the relevant dimensions. What is $C(AX, BY)$? (Check all that apply.)**

* A. $C(BY, AX)'$
* B. There is no other relevant form.
* C. $AC(X, Y)B'$
* D. $A'C(X, Y)B$
* E. $AC(X, Y)A' + BC(X, Y)B'$



**Correct Answers:** **A and C** ($C(BY, AX)'$ and $AC(X, Y)B'$)

**Explainer:** Factoring the constant matrices out of the covariance definition gives:


$$C(AX, BY) = E\left[A(X - \mu_x)(Y - \mu_y)'B'\right] = AC(X, Y)B'$$


And by the transpose identity from Question 7 ($C(U, V) = C(V, U)'$), we also have $C(AX, BY) = C(BY, AX)'$.

---

### **Question 9**

**Let $X$ be a random vector with $E[X] = \mu$ and $\text{Var}(X) = \Sigma$. What is $E[X'X]$ equal to? (Check all that apply.)**

* A. $\Sigma$
* B. $\mu'\mu + \text{Tr}(\Sigma)$
* C. $\text{Tr}(E[XX'])$
* D. $\Sigma + \mu\mu'$



**Correct Answers:** **B and C** ($\mu'\mu + \text{Tr}(\Sigma)$ and $\text{Tr}(E[XX'])$)

**Explainer:** Because $X'X$ is a $1 \times 1$ scalar, it equals its own trace. Using the cyclic property of trace ($\text{Tr}(X'X) = \text{Tr}(XX')$) and linearity of expectation:


$$E[X'X] = E[\text{Tr}(X'X)] = E[\text{Tr}(XX')] = \text{Tr}(E[XX'])$$


Since $\Sigma = E[XX'] - \mu\mu'$, we have $E[XX'] = \Sigma + \mu\mu'$. Taking the trace gives:


$$\text{Tr}(\Sigma + \mu\mu') = \text{Tr}(\Sigma) + \text{Tr}(\mu\mu') = \text{Tr}(\Sigma) + \mu'\mu$$


*(Option D, $\Sigma + \mu\mu'$, is the $p \times p$ matrix $E[XX']$, not the scalar $E[X'X]$.)*

---

### **Question 10**

**Let $x$ and $\beta$ be fixed vectors and $Y$ be a random vector, so that $E[Y] = x\beta$ and $\text{Var}(Y) = \Sigma$. Let $\hat{\beta}(w) = (x'wx)^{-1}x'wY$ where $w$ is a square, symmetric, invertible matrix. What can be said about this estimator? (Check all that apply.)**

* A. Its variance is $(x'\Sigma^{-1}x)^{-1}$ if $w = \Sigma^{-1}$.
* B. It is potentially biased depending on $w$.
* C. Its variance is $(x'x)^{-1}\sigma^2$
* D. Its variance is $(x'wx)^{-1}x'w\Sigma wx(x'wx)^{-1}$
* E. $E[\hat{\beta}(w)] = \beta$ regardless of $w$.
* F. It is equal to the least squares estimate for $\beta$ of $\Vert{}Y - x\beta\Vert{}^2$ if $w = aI$ where $a$ is a non-zero constant.
* G. It is unbiased.



**Correct Answers:** **A, D, E, F, and G**

**Explainer:**

* **Unbiasedness (E & G):** Using linearity of expectation,

$$E[\hat{\beta}(w)] = (x'wx)^{-1}x'wE[Y] = (x'wx)^{-1}(x'wx)\beta = \beta$$



This holds for *any* invertible symmetric matrix $w$, so option B is false.
* **Variance (D & A):** Letting $A = (x'wx)^{-1}x'w$ and using symmetry ($w' = w$):

$$\text{Var}(\hat{\beta}(w)) = A\Sigma A' = (x'wx)^{-1}x'w\Sigma wx(x'wx)^{-1}$$



When $w = \Sigma^{-1}$ (Generalized Least Squares), the middle terms cancel:

$$\text{Var}(\hat{\beta}(\Sigma^{-1})) = (x'\Sigma^{-1}x)^{-1}x'\Sigma^{-1}\Sigma\Sigma^{-1}x(x'\Sigma^{-1}x)^{-1} = (x'\Sigma^{-1}x)^{-1}$$



Option C, $(x'x)^{-1}\sigma^2$, only applies in the special case where $\Sigma = \sigma^2 I$ and $w = aI$.
* **OLS Special Case (F):** If $w = aI$ ($a \neq 0$), the scalar $a$ cancels out:

$$\hat{\beta}(aI) = \frac{1}{a}(x'x)^{-1}ax'Y = (x'x)^{-1}x'Y$$



which is the standard ordinary least squares estimator minimizing $\Vert{}Y - x\beta\Vert{}^2$.
