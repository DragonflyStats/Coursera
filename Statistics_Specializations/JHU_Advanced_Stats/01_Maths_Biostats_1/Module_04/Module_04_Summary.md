**Module 4: Binomial Proportions and Logs** (from Johns Hopkins University's *Mathematical Biostatistics Boot Camp 1*) focuses on interval estimation for discrete binary/binomial proportions and the mathematical and statistical properties of logarithmic transformations in biostatistical data analysis.

### **Core Mathematical Topics & Curriculum**

* **Interval Estimation for Binomial Proportions:**
* *Binomial Proportions Part A* (6 min video) and *Binomial Proportions Part B* (36 min video).
* Evaluates asymptotic and small-sample confidence intervals for an unknown population proportion $p$ from $X \sim \text{Binomial}(n, p)$:
* **Wald Interval:** $\hat{p} \pm z_{1-\alpha/2} \sqrt{\frac{\hat{p}(1 - \hat{p})}{n}}$, highlighting why its actual finite-sample coverage probability can oscillate sharply and fall well below the nominal $1 - \alpha$ level when $n$ is small or $p$ is near $0$ or $1$.
* **Wilson Score & Agresti–Coull ("Add 2 Successes and 2 Failures") Intervals:** Demonstrates how inverting the score test or adding pseudo-counts ($\tilde{p} = \frac{X + 2}{n + 4}$ for a $95\%$ interval) dramatically stabilizes coverage probabilities across parameter values.
* **Exact (Clopper–Pearson) & Likelihood-Based Intervals:** Covers conservative exact binomial intervals and relative likelihood intervals for proportions.




* **Logarithms & Log-Normal Distributions:**
* *Logs* (27 min video).
* Examines the mathematical properties of logarithmic transformations in biomedical and skewed positive data:
* **Multiplicative vs. Additive Scales:** Relates differences on the log scale ($\ln(b) - \ln(a) = \ln(b/a)$) to relative ratios and fold-changes, and connects the arithmetic mean of $\ln(X)$ to the **geometric mean** $\left(\prod_{i=1}^n X_i\right)^{1/n}$.
* **Log-Normal Distribution:** Derives properties of $X = e^Y$ where $Y \sim N(\mu, \sigma^2)$, contrasting its median and geometric mean ($e^\mu$) against its right-skewed arithmetic mean ($e^{\mu + \sigma^2/2}$) and variance ($(e^{\sigma^2} - 1)e^{2\mu + \sigma^2}$), and applying delta-method approximations for variance stabilization.





### **Assessments**

* **Module 4 Homework** (Practice Assignment)
* **Module 4 Quiz: Binomial Proportions and Logs** (Graded Assignment)
