Graded Quiz 05 covers **Categorical Predictors, Dummy Variable Parameterizations, and Matrix-Based Multiple Linear Regression** in R:

* **Column-Space Equivalence & Invariance of Fitted Values (Question 1):**
* Demonstrates that different dummy-variable encodings of a two-group design—cell-means coding ($Z = [X_1 \;\; X_2]$) versus reference-cell coding with an intercept ($X = [J_{2n} \;\; X_1]$ and $W = [J_{2n} \;\; X_2]$)—span the exact same column space because $J_{2n} = X_1 + X_2$, yielding identical projection matrices and identical fitted values $\hat{Y}$.


* **Interpreting Coefficient Estimates Across Parameterizations (Questions 2–4):**
* Contrasts how the coefficient vector $\hat{\beta}$ changes depending on the chosen reference group:
* **Cell-means matrix ($Z = [X_1 \;\; X_2]$):** Estimates the two group means directly ($\bar{Y}_1$ and $\bar{Y}_2$).
* **Intercept + Group 1 indicator ($X = [J_{2n} \;\; X_1]$):** Uses Group 2 as the baseline intercept ($\bar{Y}_2$) and estimates the group difference ($\bar{Y}_1 - \bar{Y}_2$).
* **Intercept + Group 2 indicator ($W = [J_{2n} \;\; X_2]$):** Uses Group 1 as the baseline intercept ($\bar{Y}_1$) and estimates the group difference ($\bar{Y}_2 - \bar{Y}_1$).




* **Analysis of Covariance (ANCOVA) & Manual Matrix Estimation (Questions 5–6):**
* Fits a parallel-slopes linear model combining a continuous predictor (`wt`) and a binary group indicator (`vs`) to predict `mpg` in the `mtcars` dataset without using `lm()` (solving $\hat{\beta} = (X'X)^{-1}X'Y$ directly).
* Interprets the binary dummy coefficient (`3.154`) as the vertical shift in intercept between engine types (`vs = 1` vs. `vs = 0`) and the continuous slope (`-4.4428`) as the expected decrease in fuel efficiency (`4.44` mpg) per $1,000$-pound increase in vehicle weight.
