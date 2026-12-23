Here is a summary of the core subjects covered by the **Linear Models 2 Residuals Quiz** (Questions 1–7):

### 1. The Hat Matrix ($H_X$) & Leverage Bounds *(Questions 1 & 7)*

* **Diagonal elements (leverage):** Calculating an individual observation's diagonal entry in the hat matrix $H_X = X(X^tX)^{-1}X^t$ using its row vector expressed as a column vector:

$$h_{ii} = x_i^t(X^tX)^{-1}x_i$$


* **Properties and bounds:** Using the symmetry and idempotency of $H_X$ ($H_X = H_X^t = H_X^2$) to show that hat diagonals are strictly bounded by **$0 \le h_{ii} \le 1$** (which is why the quiz marks the broader claim "between $-1$ and $1$" as **False**).

### 2. Matrix Algebra for Subset Removal *(Questions 2 & 3)*

* **Updating normal equations without refitting:** Expressing $X_{-S}^t X_{-S}$ and $X_{-S}^t Y_{-S}$ after removing a subset of rows $S$ by subtracting the contributions of the removed observations:

$$X_{-S}^t X_{-S} = X^tX - \sum_{i \in S} x_ix_i^t = X^tX - X_S^t X_S$$


$$X_{-S}^t Y_{-S} = X^ty - \sum_{i \in S} x_iy_i = X^ty - X_S^t y_S$$


* **Notation precision:** Distinguishing the outer product ($x_ix_i^t$, a $p \times p$ matrix) from the inner product ($x_i^tx_i$, a scalar), and tracking summation indices ($i \in S$ vs. $i \notin S$). These identities underpin leave-one-out diagnostics and influence measures.

### 3. Distribution of Internally Standardized Residuals *(Question 4)*

* **Failure of the $t$-distribution:** Understanding that the internally standardized residual $e_i / \sqrt{(1 - h_{ii})S^2}$ does **not** follow a $t$-distribution. Because $e_i$ is included in the calculation of the residual variance $S^2$, the numerator and denominator are **not independent**.

### 4. Independence of Residuals Under Normality *(Questions 5 & 6)*

* **Joint normality and zero covariance:** Using the standard assumption $Y \sim N(X\beta, \sigma^2 I)$ to show that the residual vector $e = (I - H_X)Y$ has zero covariance with both:
* the least-squares estimator $\hat{\beta}$ ($\text{Cov}(e, \hat{\beta}) = 0$), and
* the fitted values $\hat{Y} = H_XY$ ($\text{Cov}(e, \hat{Y}) = 0$).


* Because they are jointly multivariate normal, zero covariance implies that the residuals are **statistically independent** of both $\hat{\beta}$ and $\hat{Y}$.
