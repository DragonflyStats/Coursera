## Module 4

**Module 4: Residuals** (from *Advanced Linear Models for Data Science 2: Statistical Linear Models*, Johns Hopkins University) revisits ordinary least squares (OLS) residuals from a linear-algebraic and distributional perspective, deriving their covariance structure, standardized forms, and fast leave-one-out cross-validation formulas.

### **Core Mathematical Topics & Curriculum**

* **Distributional Properties of Residuals:**
* *Residuals* (10 min reading), *Residuals distributional results* (5 min video), and *Code demonstration* (3 min video).
* Derives the exact multivariate normal distribution of the residual vector $e = (I - H)Y \sim N\big(0,\, \sigma^2(I - H)\big)$, demonstrating why residuals have unequal variances $\text{Var}(e_i) = \sigma^2(1 - h_{ii})$ and non-zero covariances $-\sigma^2 h_{ij}$ even when true model errors are i.i.d.
* Introduces leverage values ($h_{ii}$, the diagonal elements of the hat matrix $H = X(X'X)^{-1}X'$), internally studentized residuals, and externally studentized (deleted) residuals for outlier and influence diagnostics in R.


* **Leave-One-Out & PRESS Residuals:**
* *Leave one out residuals* (8 min video) and *Press residuals* (14 min video).
* Defines the **PRESS (Prediction Residual Error Sum of Squares)** residual $e_{(i)} = y_i - \hat{y}_{i(-i)}$ as the prediction error for observation $i$ obtained from a model fitted without observation $i$.
* Proves the algebraic shortcut identity:

$$e_{(i)} = \frac{e_i}{1 - h_{ii}}$$



showing how exact leave-one-out prediction errors and the overall $\text{PRESS} = \sum_{i=1}^n \left(\frac{e_i}{1 - h_{ii}}\right)^2$ cross-validation statistic can be computed directly from a single full-sample regression fit without refitting the model $n$ times.


* **Course Wrap-Up:**
* *Thanks for taking the course* (10 min reading), concluding the *Advanced Statistics for Data Science Specialization*.



### **Graded Deliverable**

* **Residuals** (Graded Assignment • 30 min • Due Dec 24, 11:59 PM GMT)
