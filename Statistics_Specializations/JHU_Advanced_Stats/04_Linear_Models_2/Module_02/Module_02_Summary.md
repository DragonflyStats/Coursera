## Module 02

**Module 2: The Multivariate Normal Distribution** (from *Advanced Linear Models for Data Science 2: Statistical Linear Models*, Johns Hopkins University) constructs the multivariate and singular normal distributions from first principles, beginning with independent and identically distributed (i.i.d.) univariate standard normal random variables.

### **Learning Objectives**

* Summarize the foundational properties of the univariate normal distribution.
* Build the multivariate normal distribution from univariate i.i.d. normal components.
* Express the singular normal distribution as a not necessarily full-rank linear transformation of i.i.d. normals.

### **Core Mathematical Topics & Curriculum**

* **Foundations & Construction from Univariate Normals:**
* *Introduction to the multivariate normal* (10 min reading) and *Normals and multivariate normals* (8 min video).
* Defines a standard normal vector $Z = (Z_1, \dots, Z_n)'$ with $Z_i \stackrel{\text{i.i.d.}}{\sim} N(0, 1)$, and constructs general multivariate normal vectors $Y = \mu + AZ$ with mean vector $\mu$ and covariance matrix $\Sigma = AA'$.
* Establishes closure under affine transformations ($BY + c \sim N(B\mu + c,\, B\Sigma B')$), marginal normality of subvectors, and the equivalence between zero covariance and statistical independence within jointly normal vectors.


* **The Singular (Degenerate) Normal Distribution:**
* *The singular normal distribution* (7 min video).
* Generalizes the multivariate normal definition to cases where the transformation matrix $A$ is not full row rank, yielding a positive semi-definite (rather than strictly positive definite) covariance matrix $\Sigma$ whose probability mass concentrates on a lower-dimensional linear subspace and lacks a standard $p$-dimensional Lebesgue density.


* **Multivariate Normal Likelihoods:**
* *Normal likelihoods* (5 min video).
* Derives the joint probability density function and log-likelihood for full-rank multivariate normal samples, isolating the quadratic form $(y - \mu)'\Sigma^{-1}(y - \mu)$ and determinant term $\vert{}\Sigma\vert{}^{-1/2}$ used in maximum likelihood estimation.


* **Conditional Distributions:**
* *Normal conditional distributions* (8 min video).
* Partitions a jointly normal vector into $(Y_1', Y_2')'$ and derives the exact conditional distribution $Y_1 \mid Y_2 = y_2 \sim N\!\left(\mu_1 + \Sigma_{12}\Sigma_{22}^{-1}(y_2 - \mu_2),\; \Sigma_{11} - \Sigma_{12}\Sigma_{22}^{-1}\Sigma_{21}\right)$, showing how conditional expectation is linear in $y_2$ and conditional variance equals the Schur complement.


* **Supplemental Quiz Guidance:**
* *A note on the last quiz question* (10 min reading), clarifying edge cases and notation ahead of the assessment.



### **Graded Deliverable**

* **the multivariate normal** (Graded Assignment • 20 min • Due Dec 22, 11:59 PM GMT)
