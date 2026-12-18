**Module 2: Two Binomials** (from Johns Hopkins University's *Mathematical Biostatistics Boot Camp 2*, Course 2 of 4 in the *Advanced Statistics for Data Science Specialization*) covers hypothesis testing and interval estimation methods for comparing two independent binomial populations, culminating in the derivation and application of the **Delta Method**.

### **Core Mathematical Topics & Curriculum**

* **Two-Sample Binomial Hypothesis Tests:**
* *Two Sample Binomial Tests - Score Statistic* (14 min video), *Two Sample Binomial Tests - Exact Tests* (9 min video), and *Two Sample Binomial Tests - Comparing 2 Binomial Proportions* (17 min video).
* Develops score tests (using the pooled proportion $\hat{p} = \frac{X_1 + X_2}{n_1 + n_2}$ under $H_0: p_1 = p_2$), exact conditional tests, and asymptotic Wald confidence intervals for testing differences between two independent proportions.


* **Comparative Epidemiological & Risk Metrics:**
* *Relative Risks & Odds Ratios - Relative Measures* (4 min video), *Relative Risks & Odds Ratios - The Relative Risk* (8 min video), and *Relative Risks & Odds Ratios - The Odds Ratio* (7 min video).
* Defines and contrasts the three primary comparative measures for $2 \times 2$ binomial data:
* **Risk Difference:** $\text{RD} = p_1 - p_2$
* **Relative Risk (Risk Ratio):** $\text{RR} = \frac{p_1}{p_2}$
* **Odds Ratio:** $\text{OR} = \frac{p_1 / (1 - p_1)}{p_2 / (1 - p_2)}$


* Demonstrates why $\log(\widehat{\text{RR}})$ and $\log(\widehat{\text{OR}})$ exhibit faster convergence to normality and cleaner asymptotic variance expressions on the logarithmic scale before exponentiating back to form confidence intervals.


* **The Delta Method:**
* *Delta Method* (4 min video) and *Delta Method & Derivation* (9 min video).
* Uses first-order Taylor series approximations to derive the asymptotic variance of smooth, non-linear transformations $g(\hat{\theta})$:

$$\text{Var}\big(g(\hat{\theta})\big) \approx \big[g'(\theta)\big]^2 \text{Var}(\hat{\theta})$$


* Applies this theorem to derive the standard errors for $\log(\hat{p})$, $\log(\widehat{\text{RR}})$, and $\log(\widehat{\text{OR}})$ (Woolf's formula: $\text{SE}(\log \widehat{\text{OR}}) = \sqrt{\frac{1}{n_{11}} + \frac{1}{n_{12}} + \frac{1}{n_{21}} + \frac{1}{n_{22}}}$).



### **Assessments**

* **Module 2 Homework** (Practice Assignment)
* **Module 2 Quiz** (Graded Assignment)
