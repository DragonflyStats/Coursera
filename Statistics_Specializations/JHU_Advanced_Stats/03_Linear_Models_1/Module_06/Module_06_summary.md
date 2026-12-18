## Module 6

**Module 6: Bases and Residuals** (from *Advanced Linear Models for Data Science 1: Least Squares*) explores decomposing signals into linear combinations of basis functions and partitioning total variability through orthogonal residual projections.

### 1. Basis Expansions & Signal Decomposition

* **Bases Introduction:** Introduces representing functions and data vectors as linear combinations of basis columns within a design matrix.
* **Fourier Bases:** Covers trigonometric (sine and cosine) basis expansions for modeling periodic signals and frequency components.
* **Singular Value Decomposition (SVD) Bases:** Examines orthogonal empirical bases derived via SVD to capture dominant modes of variation, reinforced by an R coding example and the **Bases Quiz**.

### 2. Residual Theory & Variability Partitioning

* **Introduction to Residuals:** Analyzes the algebraic and geometric behavior of residual vectors ($e = (I - H)y$) within the orthogonal complement of the design matrix column space.
* **Partitioning Variability:** Decomposes total sum of squares ($SST = SSR + SSE$) using orthogonal projection matrices and Pythagorean identities, culminating in the **Residuals Quiz**.
