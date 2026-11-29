# Graded Quiz 04
---

### **Question 1**

**In model development, you can develop more accurate models when you have which of the following?**

* **Options:**
1. Relevant data.
2. Larger quantities of data.
3. More dependent variables.
4. Fewer independent variables.


* **Correct Answer:** **1st option — Relevant data.**
* **Explanation:** Having data that is directly relevant to the target variable is essential for building accurate predictive models; large amounts of irrelevant data or unnecessary variables only introduce noise.

---

### **Question 2**

**Assume you have a dataset called “new_dataset”, a predictor variable called X, and a target called Y, and you want to fit a simple linear regression model. Which command should you use?**

* **Options:**
1. `linear_model <- lm(Y ~ X, data = new_dataset)`
2. `linear_model <- predict(X ~ Y, data = new_dataset)`
3. `linear_model <- predict(Y ~ Z, data = new_dataset)`
4. `linear_model <- lm(X ~ Y, data = new_dataset)`


* **Correct Answer:** **1st option — `linear_model <- lm(Y ~ X, data = new_dataset)**`
* **Explanation:** In R's `lm()` function, formulas follow the syntax `target ~ predictor` (`Y ~ X`), with the dataset specified via the `data` argument.

---

### **Question 3**

**When using the `predict()` function in R, what is the default confidence level?**

* **Options:**
1. 90%
2. 95%
3. 100%
4. 85%


* **Correct Answer:** **2nd option — 95%**
* **Explanation:** In R's `predict.lm()` function, the `level` argument defaults to `0.95` (95% confidence/prediction interval).

---

### **Question 4**

**Which plot type helps you validate assumptions about normality?**

* **Options:**
1. Residual plot
2. Q-Q plot
3. Regression plots
4. Scale-location plot


* **Correct Answer:** **2nd option — Q-Q plot**
* **Explanation:** A Quantile-Quantile (Q-Q) plot compares the quantiles of model residuals against the quantiles of a theoretical normal distribution; points falling closely along the diagonal reference line validate the normality assumption.

---

### **Question 5**

**A third order polynomial regression model is described as which of the following?**

* **Options:**
1. Squared, meaning that the predictor variable in the model is squared.
2. Simple linear regression.
3. Quadratic, meaning that the predictor variable in the model is squared.
4. Cubic, meaning that the predictor variable in the model is cubed.


* **Correct Answer:** **4th option — Cubic, meaning that the predictor variable in the model is cubed.**
* **Explanation:** A third-order polynomial includes terms up to $x^3$ ($y = b_0 + b_1x + b_2x^2 + b_3x^3$), which is a **cubic** polynomial.

---

### **Question 6**

**How should you interpret an R-squared result of 0.89?**

* **Options:**
1. The X variable causes the Y variable to positively change 89% of the time.
2. There is a strong negative correlation between the variables.
3. 89% of the response variable variation is explained by a linear model.
4. 89% of the response variable variation is explained by a polynomial model.


* **Correct Answer:** **3rd option — 89% of the response variable variation is explained by a linear model.**
* **Explanation:** The coefficient of determination ($R^2 = 0.89$) measures the proportion of variance in the dependent (response) variable that is predictable from the independent variable(s) in the linear regression model.

---

### **Question 7**

**When comparing linear regression models, when will the mean squared error (MSE) be smaller?**

* **Options:**
1. When using a simple linear regression (SLR) model.
2. When using a polynomial regression model.
3. This depends on your data. The model that fits the data better has the smaller MSE.
4. When using a multiple linear regression (MLR) model.


* **Correct Answer:** **3rd option — This depends on your data. The model that fits the data better has the smaller MSE.**
* **Explanation:** MSE measures the average squared difference between observed and predicted values. Whether SLR, MLR, or polynomial regression yields a lower MSE depends on the underlying structure of the dataset and which model fits it best without underfitting or overfitting.

---

### **Quick Answer Key**

| Question | Option Order | Correct Answer |
| --- | --- | --- |
| **Q1** | **1st option** | **Relevant data.** |
| **Q2** | **1st option** | **`linear_model <- lm(Y ~ X, data = new_dataset)`** |
| **Q3** | **2nd option** | **95%** |
| **Q4** | **2nd option** | **Q-Q plot** |
| **Q5** | **4th option** | **Cubic, meaning that the predictor variable in the model is cubed.** |
| **Q6** | **3rd option** | **89% of the response variable variation is explained by a linear model.** |
| **Q7** | **3rd option** | **This depends on your data. The model that fits the data better has the smaller MSE.** |
