**Module 3: Confidence Intervals, Bootstrapping, and Plotting** (from Johns Hopkins University's *Mathematical Biostatistics Boot Camp 1*) develops exact small-sample interval estimation, likelihood-based intervals, diagnostic plotting techniques, and non-parametric computational resampling methods.

### **Core Mathematical Topics & Curriculum**

* **Parametric Confidence Intervals ($\chi^2$ & Student's $t$):**
* *Confidence Intervals and CI for Normal Variance* (15 min video), *Student's t Distribution and CI for Normal Means* (19 min video), and *T Confidence Intervals* (24 min video).
* Derives exact small-sample confidence intervals under normality assumptions:
* **Normal Variance Interval:** Uses the pivotal quantity $\frac{(n - 1)S^2}{\sigma^2} \sim \chi^2_{n-1}$ to bound $\sigma^2$ between $\frac{(n - 1)S^2}{\chi^2_{1-\alpha/2,\, n-1}}$ and $\frac{(n - 1)S^2}{\chi^2_{\alpha/2,\, n-1}}$.
* **Student's $t$ Interval for Means:** Replaces unknown $\sigma$ with sample standard deviation $S$ to form $\bar{X} \pm t_{1-\alpha/2,\, n-1} \frac{S}{\sqrt{n}}$ for one-sample, paired-difference, and two-sample (equal-variance pooled and unequal-variance Welch) comparisons.




* **Likelihood-Based Intervals:**
* *Profile Likelihoods* (8 min video).
* Introduces profile likelihood functions $L_p(\theta_1) = \max_{\theta_2} L(\theta_1, \theta_2)$ to eliminate nuisance parameters and construct likelihood ratio confidence intervals directly from relative likelihood cutoffs.


* **Distributional Diagnostics & Plotting:**
* *Plotting* (22 min video).
* Covers visual tools for evaluating distributional assumptions and comparing datasets, with particular emphasis on quantile–quantile (Q–Q) plots and how linear location-scale transformations ($Y = aX + b$) map to straight lines on Q–Q plots.


* **Non-Parametric Resampling (Jackknife & Bootstrap):**
* *The Jackknife* (12 min video) and *Bootstrapping* (17 min video).
* **Jackknife:** Estimates bias and standard error systematically by recomputing a statistic across all $n$ leave-one-out subsamples of size $n - 1$.
* **Bootstrap:** Approximates the sampling distribution of an estimator by repeatedly sampling $n$ observations *with replacement* from the empirical distribution (assigning probability $1/n$ to each observed point $x_i$) to estimate standard errors and construct empirical/percentile bootstrap confidence intervals.



### **Assessments**

* **Module 3 Homework** (Practice Assignment)
* **Module 3 Quiz: Confidence Intervals, Bootstrapping, and Plotting** (Graded Assignment)
