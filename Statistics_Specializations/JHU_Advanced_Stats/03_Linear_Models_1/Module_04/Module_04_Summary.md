## Module 4

**Module 4: General Least Squares** (from *Advanced Linear Models for Data Science 1: Least Squares*) generalizes linear regression to fitting an arbitrary full-rank design matrix $X$ to an outcome vector $y$, proving the normal equations and least squares estimator from three distinct mathematical perspectives.

### 1. General Matrix Formulation & Calculus Derivation

* **General Least Squares Setup:** Extends least squares estimation to the full matrix model $y = X\beta + \epsilon$, deriving the normal equations ($X^T X \hat{\beta} = X^T y$) and the closed-form estimator $\hat{\beta} = (X^T X)^{-1} X^T y$, supported by an R coding example.
* **Second Derivation of Least Squares:** Establishes the least squares solution through an alternative algebraic derivation without relying on multivariate matrix calculus.

### 2. Orthogonal Projections & Geometric Derivation

* **Projections & Column Spaces:** Introduces orthogonal projection matrices (the hat matrix $H = X(X^T X)^{-1} X^T$) and explores projecting the outcome vector $y$ onto the column space of $X$.
* **Third Derivation of Least Squares:** Proves the least squares estimator geometrically via orthogonality of the residual vector ($y - X\hat{\beta} \perp \mathcal{C}(X)$), reinforced by an R coding example and culminating in the **General Least Squares Quiz**.
