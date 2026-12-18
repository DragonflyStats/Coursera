
# Quiz 2: Quadratic Forms, Contrasts, Studentized Residuals & Intervals

*(7 Questions)*

### Question 1

**Let $X \sim N(\mu, \Sigma)$ be $n$ dimensional, what is the distribution of $(X - \mu)^t A (X - \mu)$ for a symmetric matrix $A$ of rank $k$?**

* **A.** Always chi squared with $k$ degrees of freedom if $A\Sigma$ is idempotent.
* **B.** Always chi with $k$ degrees of freedom if $A\Sigma$ is not idempotent.
* **C.** Always chi squared with $n$ degrees of freedom if $A\Sigma$ is not idempotent.
* **D.** Always chi squared with $n$ degrees of freedom if $A\Sigma$ is idempotent.
* **E.** Always chi squared with $n$ degrees of freedom.

**Correct Answer:** **A**

**Explainer:** By the theorem on quadratic forms of multivariate normal random vectors, $(X - \mu)^t A (X - \mu) \sim \chi^2_k$ where $k = \text{rank}(A)$ if and only if $A\Sigma$ is idempotent.

---

### Question 2

**Consider a linear model $Y \sim N(X\beta, \sigma^2 I)$. Let $k$ be a $p \times 1$ vector of contrasts and let $s$ be the residual standard deviation. What can be said about $\left(\frac{k^t\hat{\beta} - m}{\sqrt{s / (k^t(X'X)^{-1}k)}}\right)^2$? (Check all that apply.)**

* **A.** If $k^t\beta = m$ it follows a square of T distribution with $n - p$ degrees of freedom.
* **B.** The set of values of $m$ such that this test statistic is less than $t^2_{0.95, n-p}$ is a 95% confidence interval for $k^t\beta$. Here $t_{a,b}$ is the $a$ quantile of the T distribution with $n - p$ degrees of freedom.
* **C.** It is the F statistic for the general linear hypothesis test of $H_0 : k^t\beta = m$ versus $H_a : k^t\beta \neq m$.
* **D.** If $k^t\beta = m$ it follows an F distribution with 1 numerator degrees and $n - p$ denominator degrees of freedom.

**Correct Answers:** **A, B, C, D**

**Explainer:** Under the null hypothesis $H_0: k^t\beta = m$, the squared $t$-statistic for a single linear contrast follows both $t^2_{n-p}$ (A) and $F_{1, n-p}$ (D), and serves as the general linear hypothesis $F$-statistic (C). Inverting the test produces the confidence interval in (B). *(Note: the denominator has a minor typo showing $s$ instead of $s^2$, and a two-sided 95% CI technically uses $t^2_{0.975, n-p}$ rather than $t^2_{0.95, n-p}$.)*

---

### Question 3

**Let $e_i$ be residual $i$ from a linear model under the assumption that $Y \sim N(X\beta, \sigma^2 I)$. What can be said about $\frac{e_i}{s\sqrt{1 - h_{ii}}}$ where $var(e_i) = (1 - h_{ii})\sigma^2$ and $s$ is the residual standard deviation.**

* **A.** It does not follow a T distribution.
* **B.** It does follow a T distribution.

**Correct Answer:** **A**

**Explainer:** This is the *internally* studentized residual. Because the residual $e_i$ is used in the computation of the residual standard deviation $s$, the numerator and denominator are **not independent**, so the ratio does not follow a $t$-distribution.

---

### Question 4

**In a prediction interval where we want to predict at $p \times 1$ vector $x_{\text{new}}$, if we collect data so that $x_{\text{new}}^t(X^tX)^{-1}x_{\text{new}}$ goes to zero as $n \to \infty$ then our prediction interval will converge to a point at the true value?**

* **A.** False
* **B.** True

**Correct Answer:** **A**

**Explainer:** The variance of a new observation's prediction error is $\sigma^2\big(1 + x_{\text{new}}^t(X^tX)^{-1}x_{\text{new}}\big)$. Even when $x_{\text{new}}^t(X^tX)^{-1}x_{\text{new}} \to 0$, the irreducible noise term $\sigma^2$ remains, so the prediction interval never shrinks to a single point.

---

### Question 5

**In a confidence interval for $x_{\text{new}}^t\beta$ if we collect data so that $x_{\text{new}}^t(X^tX)^{-1}x_{\text{new}}$ goes to zero as $n \to \infty$ then our confidence interval will converge to a point at the true value?**

* **A.** True
* **B.** False

**Correct Answer:** **A**

**Explainer:** For a confidence interval of the *mean* response $x_{\text{new}}^t\beta$, there is no irreducible error term: the variance is $\sigma^2 x_{\text{new}}^t(X^tX)^{-1}x_{\text{new}}$, which converges to $0$ as $n \to \infty$. Thus, the interval converges to a point at the true value.

---

### Question 6

**Let $K$ be a full row rank $2 \times p$ matrix, consider the model $Y \sim N(X\beta, \sigma^2 I)$, null hypothesis $H_0 : K\beta = m$, and test statistic $0.5(K\hat{\beta} - m)^t(K(X^tX)^{-1}K^t S^2)^{-1}(K\hat{\beta} - m)$ where $s$ is the residual variance estimate. Which of the following are true? (Check all that apply.)**

* **A.** This statistic is distributed as an F distribution with 2 numerator degrees of freedom and $n - p$ denominator degrees of freedom.
* **B.** The set of $m$ for which you fail to reject the null hypothesis using this statistic forms an ellipse.
* **C.** The square root of this test statistic follows a T distribution with $n - p$ degrees of freedom.
* **D.** You reject if this test statistic is larger than the upper $\alpha / 2$ or lower $\alpha / 2$ quantiles of the relevant F distribution.
* **E.** The test statistic is Chi-squared distributed with $n - p$ degrees of freedom.

**Correct Answers:** **A, B**

**Explainer:** Because $K$ has 2 linearly independent rows, the quadratic form scaled by $1/2$ follows an $F_{2, n-p}$ distribution (A). Setting this quadratic form $\le F_{1-\alpha, 2, n-p}$ defines a 2D confidence region shaped like an ellipse (B). It is not a squared $t$ (C requires 1 numerator df), the $F$-test is strictly upper-tailed (not two-tailed as in D), and it is not $\chi^2_{n-p}$ (E).

---

### Question 7

**Let $e_{i,-i} = Y_i - \hat{Y}_{i,-i}$ be residual $i$ from a linear model under the assumption that $Y \sim N(X\beta, \sigma^2 I)$ where $\hat{Y}_{i,-i}$ refers to the predicted value for subject $i$ where the model was fit with the $i^{th}$ data point removed. Let $S_{-i}$ be the estimated residual standard deviation obtained from the model fit with the $i^{th}$ data point removed. Consider the statistic $\frac{e_{i,-i}}{S_{-i}\sqrt{1 - h_{ii}}}$ where $var(e_{i,-i}) = (1 - h_{ii})\sigma^2$. What can be said about this statistic (check all that apply)?**

* **A.** This statistic is the ratio of a standard normal divided by the square root of a Chi-squared divided by its degrees of freedom.
* **B.** It follows a T distribution with $n - p - 1$ degrees of freedom.
* **C.** It follows a T distribution with $n - p$ degrees of freedom.
* **D.** It does not follow a T distribution since the $e_{i,-i}$ and $S_{-i}$ are not independent.
* **E.** $e_{i,-i}$ and $S_{-i}$ are independent.

**Correct Answers:** **A, B, E**

**Explainer:** This is the *externally* studentized (deleted) residual. Because observation $i$ is excluded when fitting $S_{-i}$, the numerator $e_{i,-i}$ and denominator $S_{-i}$ are independent (E). That independence makes the statistic an exact ratio of a standard normal over the square root of an independent chi-squared divided by its degrees of freedom (A), which follows a $t$-distribution with $n - p - 1$ degrees of freedom (B).
