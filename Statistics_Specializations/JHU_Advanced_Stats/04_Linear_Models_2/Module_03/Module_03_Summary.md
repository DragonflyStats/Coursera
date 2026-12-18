## Module 03

**Module 3: Distributional Results** (from *Advanced Linear Models for Data Science 2: Statistical Linear Models*, Johns Hopkins University) applies the multivariate normal theory established in Module 2 to derive the exact sampling distributions, confidence regions, and hypothesis tests used for inference in multivariable linear regression.

### **Core Mathematical Topics & Curriculum**

* **Distributional Foundations & Quadratic Forms:**
* *Distributional results* (10 min reading) and *Chi squared results for quadratic forms* (10 min video).
* Derives the exact multivariate normal distribution of the ordinary least squares estimator $\hat{\beta} \sim N\big(\beta,\, \sigma^2(X'X)^{-1}\big)$, establishes the chi-squared distribution of the scaled residual sum of squares $\frac{1}{\sigma^2} Y'(I - H)Y \sim \chi^2_{n-p}$ (where $H = X(X'X)^{-1}X'$ is the projection/hat matrix), and proves the statistical independence of $\hat{\beta}$ and the unbiased variance estimator $s^2 = \frac{e'e}{n-p}$.


* **Confidence Intervals for Regression Coefficients:**
* *Confidence intervals for regression coefficients* (6 min video).
* Combines normal coefficient estimates with the independent $\chi^2_{n-p}$ variance estimate to construct Student's $t$-distributed pivot quantities $\frac{\hat{\beta}_j - \beta_j}{s \sqrt{[(X'X)^{-1}]_{jj}}} \sim t_{n-p}$ and two-sided confidence intervals for individual slopes and linear contrasts $c'\beta$.


* **F-Distributions & Nested Model Comparisons:**
* *F distribution* (4 min video) and *Coding example* (7 min video).
* Derives the $F$-statistic from the ratio of independent scaled quadratic forms to test general linear hypotheses ($H_0: C\beta = d$) and compare reduced versus full nested linear models in R.


* **Prediction Intervals:**
* *Prediction intervals* (11 min video) and *Coding example* (5 min video).
* Contrasts confidence intervals for the conditional mean response $x_0'\beta$ against wider prediction intervals for a new, unobserved outcome $y_0 = x_0'\beta + \epsilon_0$, accounting for both parameter estimation uncertainty and irreducible error variance:

$$\hat{y}_0 \pm t_{1-\alpha/2,\, n-p}\, s \sqrt{1 + x_0'(X'X)^{-1}x_0}$$




* **Joint Confidence Ellipsoids:**
* *Confidence ellipsoids* (7 min video) and *Coding example* (6 min video).
* Generalizes univariate intervals to multi-parameter joint confidence regions defined by the quadratic form $(\hat{\beta} - \beta)'(X'X)(\hat{\beta} - \beta) \le p\, s^2 F_{1-\alpha,\, p,\, n-p}$, demonstrating how correlated predictors tilt and elongate the resulting ellipsoid in R.



### **Graded Deliverable**

* **Distributional results** (Graded Assignment • 20 min • Due Dec 23, 11:59 PM GMT)
