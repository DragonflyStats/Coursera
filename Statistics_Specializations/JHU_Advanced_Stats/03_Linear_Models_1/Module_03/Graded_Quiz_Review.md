The quiz covers **Simple Linear Regression** fundamentals—specifically the geometric properties of Ordinary Least Squares (OLS) residuals, the behavior of standardized regression models, and algebraic derivations of slope estimates.

* **Orthogonality & Properties of Residuals (Questions 1 & 2):**
* Explores the normal equations in OLS linear regression, establishing that the residual vector $e = Y - \hat{\beta}_0 - \hat{\beta}_1 X$ is orthogonal to the intercept vector ($J_n$) and the predictor vector ($X$), meaning $\langle e, X \rangle = \langle e, J_n \rangle = 0$.


* Clarifies that residual orthogonality applies strictly to the linear subspace spanned by the model predictors rather than arbitrary non-linear functions $h(X)$.




* **Standardized Regression & Model Fitting (Questions 3 & 4):**
* Examines fitting a linear model on centered and scaled variables ($\tilde{X}_i$ and $\tilde{Y}_i$ with mean $0$ and standard deviation $1$), demonstrating that the estimated intercept $\hat{\beta}_0$ equals $0$ and the estimated slope $\hat{\beta}_1$ equals the Pearson correlation between $X$ and $Y$.


* Applies simple linear regression (`hp ~ wt`) to the `mtcars` dataset to generate a point prediction (`136.66` hp) for a 3,000-pound vehicle.




* **Algebraic Relationships of the OLS Slope (Questions 5 & 6):**
* Compares forward versus reverse regression slopes ($\hat{\beta}_{Y\vert{}X}$ vs. $\hat{\beta}_{X\vert{}Y}$), showing that their ratio equals the squared ratio of their standard deviations, $(S_Y / S_X)^2$.


* Derives the OLS slope formula when variables are scaled to unit variance without being mean-centered and satisfy $\langle X, Y \rangle = 0$, simplifying to $-n\bar{X}\bar{Y}/(n - 1)$.
