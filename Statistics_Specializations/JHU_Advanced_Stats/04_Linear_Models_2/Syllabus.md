## Syllabus

Syllabus for **Johns Hopkins University — Advanced Linear Models for Data Science 2: Statistical Linear Models** (Course 4 of 4 in the *Advanced Statistics for Data Science Specialization*), detailing the mathematical scope, module objectives, learning components, and graded deliverables.

---

## Course Overview & Academic Positioning

* **Course Title:** Advanced Linear Models for Data Science 2: Statistical Linear Models
* **Institution:** Johns Hopkins University (Bloomberg School of Public Health)
* **Specialization Context:** Course 4 of 4 in the *Advanced Statistics for Data Science Specialization* (building directly on *Advanced Linear Models for Data Science 1: Least Squares*, *Mathematical Biostatistics Boot Camp 1*, and *Mathematical Biostatistics Boot Camp 2*)
* **Instructor:** Brian Caffo, PhD (Professor, Department of Biostatistics)
* **Difficulty Level:** Advanced
* **Estimated Commitment:** 6 weeks of study at 1–2 hours per week (with flexible self-paced deadlines)
* **Passing Requirement:** Pass all four module-level graded assessments

### Course Description & Learning Objectives

This course provides a rigorous linear-algebraic and mathematical treatment of statistical linear regression modeling. Moving beyond purely computational or algorithmic regression workflows, students derive the exact distributional and moment properties of ordinary least squares (OLS) estimators from first principles. Upon completing the course, learners gain a formal mathematical foundation in multivariate expectations, quadratic forms, the multivariate and singular normal distributions, multivariable distributional theory, and residual diagnostics—substantially deepening their theoretical command of applied regression models.

### Recommended Prerequisites

Before starting Module 1, learners should have:

* **Linear Algebra & Multivariate Calculus:** Comfort with matrix multiplication, transposes, inverses, projections, idempotent/symmetric matrices, rank, and vector/matrix differentiation.
* **Statistics & Regression Models:** Prior exposure to basic probability, hypothesis testing, confidence intervals, and standard linear regression.
* **Proof-Based Mathematics:** Familiarity with reading and constructing formal mathematical proofs and algebraic derivations.
* **R Programming:** Basic fluency in R for verifying matrix operations, simulations, and linear model diagnostics in the Coursera Lab Sandbox.

---

## Detailed Module-by-Module Syllabus

### Module 1: Introduction and Expected Values

* **Module Overview:** Establishes the mathematical preliminaries and notation for the course, introduces expected values and covariance operators for random vectors and matrices, derives expectations of quadratic forms, and proves the foundational moment properties (unbiasedness and covariance structure) of ordinary least squares estimates.
* **Core Topics & Curriculum Items:**
1. **Course Orientation & Textbook Foundations:** Introductory video (2 min), *Welcome to the class* reading (10 min), and *Course textbook* reading (10 min).
2. **Foundations of Expectation:** *Introduction to expected values* reading (10 min) and *Multivariate expected values, the basics* video (4 min), covering linearity of expectation across random vectors.
3. **Matrix Expectation & Covariance Operations:** *Expected values, matrix operations* video (2 min), *Multivariate variances and covariances* video (5 min), and *Multivariate covariance and variance matrix operations* video (5 min), establishing rules such as $E[AXB + C] = A E[X] B + C$ and $\text{Var}(AX) = A \text{Var}(X) A'$.
4. **Quadratic Forms:** *Expected values of quadratic forms* video (3 min), deriving $E[X'AX] = \text{tr}(A\Sigma) + \mu'A\mu$.
5. **Moments of OLS Estimators:** *Expected value properties of least squares estimates* video (13 min), proving $E[\hat{\beta}] = \beta$ and $\text{Var}(\hat{\beta}) = \sigma^2 (X'X)^{-1}$.


* **Graded Assessment:** `Expected Values` (Graded Assignment • 30 min)

---

### Module 2: The Multivariate Normal Distribution

* **Module Overview:** Constructs the multivariate normal distribution from first principles starting with independent and identically distributed (i.i.d.) univariate standard normal random variables, and extends the framework to handle singular (degenerate) normal distributions where the covariance matrix is not full rank.
* **Core Topics & Analytical Scope:**
* Constructing general multivariate normal vectors $Y = \mu + \Sigma^{1/2}Z$ from i.i.d. $N(0, 1)$ components.
* Joint density functions, moment generating functions, linear transformations, marginal distributions, and conditional distributions of multivariate normal vectors.
* Independence of linear and quadratic forms (Cochran's theorem foundations) and geometric projections onto orthogonal subspaces.
* Characterization and properties of **singular multivariate normal distributions** arising when covariance matrices are positive semi-definite rather than strictly positive definite.


* **Graded Assessment:** `the multivariate normal` (Graded Assignment)

---

### Module 3: Distributional Results

* **Module Overview:** Applies the multivariate normal theory developed in Module 2 to derive the exact sampling distributions of parameter estimates, variance estimators, and test statistics used for inference in multivariable linear regression.
* **Core Topics & Analytical Scope:**
* Exact multivariate normal sampling distribution of the OLS coefficient vector $\hat{\beta} \sim N\big(\beta,\, \sigma^2(X'X)^{-1}\big)$.
* Chi-squared ($\chi^2$) distribution of the scaled residual sum of squares $\frac{1}{\sigma^2} Y'(I - H)Y \sim \chi^2_{n-p}$ and unbiasedness of the variance estimator $s^2 = \frac{e'e}{n-p}$.
* Proof of statistical independence between $\hat{\beta}$ and $s^2$ via orthogonal projection matrices.
* Derivation of Student's $t$-distributions for individual regression coefficients and linear contrasts, and $F$-distributions for nested model comparisons and general linear hypotheses $H_0: C\beta = d$.


* **Graded Assessment:** `Distributional results` (Graded Assignment)

---

### Module 4: Residuals

* **Module Overview:** Revisits regression residuals from a linear-algebraic and distributional standpoint, deriving their covariance structure, standardized forms, and computationally efficient leave-one-out cross-validation formulas.
* **Core Topics & Analytical Scope:**
* Exact distribution of the ordinary residual vector $e = (I - H)Y \sim N\big(0,\, \sigma^2(I - H)\big)$, highlighting why residuals have unequal variances $\sigma^2(1 - h_{ii})$ and non-zero correlations even when true errors are i.i.d.
* Leverage values (diagonal entries $h_{ii}$ of the hat matrix $H = X(X'X)^{-1}X'$), internally studentized residuals, and externally studentized (deleted) residuals.
* **PRESS (Prediction Residual Error Sum of Squares) Residuals:** Deriving the exact algebraic identity $e_{(i)} = \frac{e_i}{1 - h_{ii}}$ to compute leave-one-out prediction errors and the PRESS statistic directly from a single model fit without refitting the regression $n$ times.


* **Graded Assessment:** `Residuals` (Graded Assignment)

---

## Summary Roadmap

| Module | Title | Primary Mathematical Focus | Graded Deliverable |
| --- | --- | --- | --- |
| **Module 1** | Introduction and Expected Values | Multivariate expectations, covariance matrices, quadratic forms, and OLS moments | `Expected Values` |
| **Module 2** | The Multivariate Normal Distribution | Construction from i.i.d. normals, affine transformations, and singular normal distributions | `the multivariate normal` |
| **Module 3** | Distributional Results | Sampling distributions of $\hat{\beta}$, $s^2$, $t$-statistics, and $F$-statistics in multivariable regression | `Distributional results` |
| **Module 4** | Residuals | Residual covariance $\sigma^2(I - H)$, leverage $h_{ii}$, and fast PRESS residual computation | `Residuals` |
