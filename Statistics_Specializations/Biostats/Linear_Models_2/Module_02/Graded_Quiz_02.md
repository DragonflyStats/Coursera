# Graded Quiz 2: Multivariate Normal, Idempotent Matrices, GLS & Block Matrix Inverse

*(5 Questions)*

### Question 1

**If $X$ is multivariate normal, then (check all that apply)**

* **A.** All of the subvectors of $x$ are multivariate (or univariate as applicable) normals
* **B.** If $A$ is any matrix, $AX$ is multivariate normal (or univariate normal as applicable).
* **C.** If $X_a$ is a subvector of $X$ and $X_b$ is a subvector of the remaining elements of $X$, the distribution of $X_a \mid X_b$ is multivariate normal (or univariate normal as applicable).
* **D.** $Var(X)$ being diagonal implies all of the elements of $X$ are mutually independent.
* **E.** If $A$ is a full row rank matrix, then $AX$ is multivariate normal (or univariate normal as applicable).

**Correct Answers:** **A, C, D, E** *(per course grading)*

**Explainer:** Every marginal subvector (A) and conditional subvector (C) of a multivariate normal vector is normal, and zero covariance implies independence for jointly normal variables (D). For linear transformations $AX$, this course's grader strictly distinguishes between *non-singular* and *singular* multivariate normal: a full row rank matrix $A$ guarantees a non-singular multivariate normal distribution (E), whereas an arbitrary matrix $A$ (B) can produce a singular distribution and is marked incorrect.

---

### Question 2

**For symmetric idempotent matrices**

* **A.** The trace equals the rank
* **B.** The trace does not necessarily equal the rank.

**Correct Answer:** **A**

**Explainer:** Because an idempotent matrix satisfies $P^2 = P$, all of its eigenvalues are either $0$ or $1$. The trace is the sum of the eigenvalues, which equals the number of eigenvalues equal to $1$—and for a symmetric (diagonalizable) matrix, that equals the rank.

---

### Question 3

**If $Y \mid X \sim N(X\beta, \Sigma)$ where $\Sigma$ is known. The ML estimate of $\beta$ is?**

* **A.** $(X'\Sigma X)^{-1}X'\Sigma Y$
* **B.** $(X'X)^{-1}X'Y$
* **C.** $(X'\Sigma^{-1}X)^{-1}X'Y$
* **D.** $(X'\Sigma^{-1}X)^{-1}X'\Sigma^{-1}Y$
* **E.** $(X'X)^{-1}X'\Sigma^{-1}Y$

**Correct Answer:** **D**

**Explainer:** Maximizing the multivariate normal log-likelihood for $Y \mid X \sim N(X\beta, \Sigma)$ is equivalent to minimizing the Mahalanobis distance $(Y - X\beta)'\Sigma^{-1}(Y - X\beta)$. Setting the derivative with respect to $\beta$ to zero yields the Generalized Least Squares (GLS) estimator: $\hat{\beta} = (X'\Sigma^{-1}X)^{-1}X'\Sigma^{-1}Y$.

---

### Question 4

**If $A = \begin{pmatrix} 1 & 0 \\ 1 & 0 \\ 0 & 1 \end{pmatrix}$ and $X \sim N(0, \Sigma)$ is a $2 \times 1$ multivariate normal. Then (check all that apply)**

* **A.** $Var(AX)$ is non-negative (positive semi-) definite
* **B.** $AX$ is singular normally distributed
* **C.** $Var(AX)$ is not full rank
* **D.** $AX$ is normally distributed
* **E.** $Var(AX)$ is not positive definite
* **F.** $Var(AX)$ is not invertible
* **G.** $Var(AX)$ is not square

**Correct Answers:** **A, B, C, E, F** *(per course grading)*

**Explainer:** $Var(AX) = A\Sigma A'$ is a $3 \times 3$ square covariance matrix (so G is false), which means it is always positive semi-definite (A). Because $A$ only has 2 columns, $\text{rank}(A\Sigma A') \le 2 < 3$, so it is not full rank (C), not strictly positive definite (E), and not invertible (F). Under the course's strict convention, $AX$ is specifically *singular* normally distributed (B), so the grader marks the generic statement "$AX$ is normally distributed" (D) as incorrect.

---

### Question 5

**Let $X = [X_1'\ X_2']'$ where $X \sim N(0, \Sigma)$ for $\Sigma = \begin{pmatrix} \Sigma_{11} & \Sigma_{12} \\ \Sigma_{12}' & \Sigma_{22} \end{pmatrix}$, what is the upper left block entry of $\Sigma^{-1}$? (Check all that apply)**

* **A.** $\Sigma_{11} - \Sigma_{12}\Sigma_{22}^{-1}\Sigma_{12}'$
* **B.** $Var(X_1 \mid X_2)$

**Correct Answers:** **A, B** *(per course grading)*

**Explainer:** Mathematically, the upper-left block of $\Sigma^{-1}$ is the **inverse** of the Schur complement: $(\Sigma_{11} - \Sigma_{12}\Sigma_{22}^{-1}\Sigma_{12}')^{-1} = \big(Var(X_1 \mid X_2)\big)^{-1}$. Because the quiz contains a typo omitting the $^{-1}$ exponent on both choices, selecting both A and B earns full credit (1/1).

---
