
### **Module 2: Conditional Probability, Bayes' Rule, Likelihood, Distributions, and Asymptotics**

*(Mathematical Biostatistics Boot Camp 1 — Johns Hopkins University)*

* **Module Overview:** Develops the core mathematical machinery of statistical inference, moving from conditional probability and diagnostic testing to parametric likelihood functions, foundational discrete and continuous distributions, and large-sample asymptotic theorems.
* **Core Mathematical Topics & Curriculum:**
* **Conditional Probability & Diagnostic Testing:**
* *Conditional Probabilities and Densities* (14 min video) and *Bayes' Rule and DLRs* (23 min video).
* Defines conditional probability $P(A \mid B) = \frac{P(A \cap B)}{P(B)}$, conditional PDFs $f(y \mid x) = \frac{f(x, y)}{f_X(x)}$, independence, the Law of Total Probability, Bayes' rule for updating prior disease prevalence with test results, and Diagnostic Likelihood Ratios ($\text{DLR}_+ = \frac{\text{Sensitivity}}{1 - \text{Specificity}}$, $\text{DLR}_- = \frac{1 - \text{Sensitivity}}{\text{Specificity}}$).


* **Likelihood Inference:**
* *Likelihood* (32 min video).
* Introduces the likelihood function $L(\theta; x) = \prod_{i=1}^n f(x_i; \theta)$ as a function of the unknown parameter $\theta$ given observed data, log-likelihood maximization (MLE), and likelihood ratios for comparing parameter plausibility.


* **Parametric Probability Distributions:**
* *Bernoulli Distribution and Binomial Trials* (15 min video) and *The Normal Distribution* (28 min video).
* Covers discrete binary trials ($X \sim \text{Bernoulli}(p)$) and independent counts ($X \sim \text{Binomial}(n, p)$ with mean $np$ and variance $np(1-p)$), alongside the continuous Gaussian family ($X \sim N(\mu, \sigma^2)$), $Z$-score standardization, and normal quantiles.


* **Large-Sample Asymptotics:**
* *Limits and LLN* (18 min video) and *CLT and Confidence Intervals* (23 min video).
* Establishes convergence in probability, the **Law of Large Numbers (LLN)** ($\bar{X}_n \xrightarrow{P} \mu$), and the **Central Limit Theorem (CLT)** ($\frac{\bar{X}_n - \mu}{\sigma / \sqrt{n}} \xrightarrow{d} N(0, 1)$), applying the CLT to construct asymptotic $95\%$ Wald confidence intervals $\bar{X} \pm 1.96 \frac{s}{\sqrt{n}}$.




* **Assessments:**
* *Module 2 Homework* (Practice Assignment)
* *Module 2 Quiz: Conditional Probability, Bayes' Rule, Likelihood, Distributions, and Asymptotics* (Graded Assignment)
