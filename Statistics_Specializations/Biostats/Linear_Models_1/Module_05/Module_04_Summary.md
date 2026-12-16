## Module 5

**Module 5: Least Squares Examples** (from *Advanced Linear Models for Data Science 1: Least Squares*) connects general matrix least squares theory to canonical statistical models by demonstrating how different design matrix constructions represent standard analytical techniques.

### 1. Design Matrices & Group Effects

* **Basic Examples of Design Matrices and Fits:** Illustrates how to encode predictors into full-rank design matrices ($X$) and interpret the resulting parameter estimates ($\hat{\beta}$) and fitted values across common linear model setups.
* **Group Effects (One-Way ANOVA):** Formulates categorical group comparisons within a general linear model framework using indicator (dummy) variables to estimate group means and treatment contrasts.

### 2. Reparameterization & ANCOVA

* **Change of Parameterization:** Examines how transforming or re-indexing columns of the design matrix (such as reference-cell coding versus cell-means coding) alters parameter interpretations while preserving the column space and fitted values.
* **Analysis of Covariance (ANCOVA):** Combines continuous covariates with categorical group indicators in a unified design matrix to compare adjusted group means and slopes, culminating in the **Least Squares Examples Quiz**.
