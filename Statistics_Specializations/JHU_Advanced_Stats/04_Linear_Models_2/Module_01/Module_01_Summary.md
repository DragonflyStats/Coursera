## Module 01

**Module 1: Introduction and Expected Values** (from *Advanced Linear Models for Data Science 2: Statistical Linear Models*, Johns Hopkins University) establishes the mathematical groundwork for treating ordinary least squares (OLS) regression from a linear-algebraic perspective.

### **Learning Objectives**

* Recognize the overall course structure and mathematical prerequisites (linear algebra, multivariate calculus, proof-based math, basic statistics, and R).
* Explain expected values, variances, and covariance matrices for multivariate random vectors.
* Express and derive the fundamental moment properties of least squares estimates.

### **Core Mathematical Topics & Curriculum**

* **Course Orientation & Textbook Foundations:**
* *Introductory video* (2 min), *Welcome to the class* (10 min reading), and *Course textbook* (10 min reading), which set up the notation and theoretical roadmap for the specialization.


* **Multivariate Expectations & Matrix Operations:**
* *Introduction to expected values* (10 min reading), *Multivariate expected values, the basics* (4 min video), and *Expected values, matrix operations* (2 min video).
* Extends scalar expectation linearly to random vectors and matrices, establishing core identities such as $E[AXB + C] = A E[X] B + C$.


* **Multivariate Variances & Covariance Matrices:**
* *Multivariate variances and covariances* (5 min video) and *Multivariate covariance and variance matrix operations* (5 min video).
* Defines the variance-covariance matrix $\Sigma = \text{Var}(X) = E[(X - \mu)(X - \mu)']$ and derives transformation rules for linear combinations, including $\text{Var}(AX) = A \Sigma A'$.


* **Expected Values of Quadratic Forms:**
* *Expected values of quadratic forms* (3 min video).
* Derives the trace formula for scalar quadratic forms $X'AX$:

$$E[X'AX] = \text{tr}(A\Sigma) + \mu'A\mu$$




* **Moment Properties of Least Squares Estimates:**
* *Expected value properties of least squares estimates* (13 min video).
* Applies matrix expectation and covariance rules to $\hat{\beta} = (X'X)^{-1}X'Y$ under the Gauss–Markov assumptions ($E[Y] = X\beta$, $\text{Var}(Y) = \sigma^2 I$) to prove unbiasedness ($E[\hat{\beta}] = \beta$), derive the coefficient covariance matrix ($\text{Var}(\hat{\beta}) = \sigma^2(X'X)^{-1}$), and establish the unbiasedness of the residual variance estimator $s^2 = \frac{e'e}{n - p}$.



### **Graded Deliverable**

* **Expected Values** (Graded Assignment • 30 min • Due Dec 21, 11:59 PM GMT)
