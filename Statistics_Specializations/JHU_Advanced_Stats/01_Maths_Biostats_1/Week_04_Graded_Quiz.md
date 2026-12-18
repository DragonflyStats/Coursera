Here is the complete, formatted breakdown of all 5 statistical inference and simulation questions—confirming your `Correct` selections, resolving the multi-select items in **Question 4**, and providing clear mathematical explainers for each:

---

### **Question 1** *(Already Correct)*

**You would like to estimate the prevalence of a disease. You randomly sample 10 people from the population of interest and 4 of them have the condition. Using a Beta prior with $\alpha$ and $\beta$ both being 1010, what is the posterior mean prevalence closest to?**

* **Options:**
1. `.50`
2. `.30`
3. `.10`
4. `.40`
5. `.90`
6. `.80`
7. `.60`
8. `0.20`
9. `.70`


* **Correct Answer:** **Option 1 — `.50**`
* **Explainer:** With a $\text{Beta}(\alpha, \beta)$ prior and $x = 4$ successes in $n = 10$ trials, the conjugate posterior distribution is $\text{Beta}(\alpha + x,\, \beta + n - x) = \text{Beta}(1014,\, 1016)$. The posterior mean is:

$$\frac{1014}{1014 + 1016} = \frac{1014}{2030} \approx \mathbf{0.4995 \approx .50}$$



*(Because the prior is heavily concentrated around $0.50$, the 10 observations barely shift the posterior mean.)*

---

### **Question 2** *(Already Correct)*

**You simulate a lot of $\text{lognormal}(5, 1)$ random variables and take their geometric mean. What will it likely be close to?**

* **Options:**
1. $e^5$
2. `5`
3. `5+1/2`
4. $e^{5 + 1/2}$


* **Correct Answer:** **Option 1 — $e^5$**
* **Explainer:** If $X \sim \text{Lognormal}(\mu = 5, \sigma^2 = 1)$, then $\ln(X) \sim N(5, 1)$. The log of the sample geometric mean is the arithmetic average of $\ln(X_i)$, which converges by the Law of Large Numbers to $E[\ln(X)] = 5$, so the geometric mean itself converges to $\mathbf{e^5}$.

---

### **Question 3** *(Already Correct)*

**You simulate a lot of $\text{lognormal}(5, 1)$ random variables and take their mean. What is this number closest to?**

* **Options:**
1. $e^5$
2. `5`
3. `5+1/2`
4. $e^{5 + 1/2}$


* **Correct Answer:** **Option 4 — $e^{5 + 1/2}$**
* **Explainer:** The arithmetic expected value of a $\text{Lognormal}(\mu, \sigma^2)$ distribution is $E[X] = \exp\!\left(\mu + \frac{\sigma^2}{2}\right)$. Substituting $\mu = 5$ and $\sigma^2 = 1$ gives $\mathbf{e^{5 + 1/2}}$.

---

### **Question 4** *(Multi-Select — Check All That Are True)*

**If you simulate a very large number of $\text{binomial}(n, p)$ random variables, calculate a 95% Wald confidence interval for $p$ and calculate the percentage of times the intervals cover the value of $p$ used for simulation ($p$ is neither $0$ nor $1$). Which of the following are true about the percentage of times the intervals cover the true value (check all that are true)?**

* **Options:**
1. As $n$ goes to infinity, the percentage will be close to 95%.
2. The percentage may not be 95% if $n$ is small.
3. As the number of simulations goes to infinity, the percentage is guaranteed to converge to 95%.
4. The percentage may not be 95% because the interval is based on the CLT, which may not be a good approximation for this specific combination for $n$ and $p$.


* **Correct Answers:** **Option 1, Option 2, and Option 4** *(1st, 2nd, and 4th checkboxes)*
* **As $n$ goes to infinity, the percentage will be close to 95%.**
* **The percentage may not be 95% if $n$ is small.**
* **The percentage may not be 95% because the interval is based on the CLT, which may not be a good approximation for this specific combination for $n$ and $p$.**


* **Explainer:** Because the Wald confidence interval ($\hat{p} \pm 1.96\sqrt{\hat{p}(1-\hat{p})/n}$) relies on a normal approximation via the Central Limit Theorem, its actual coverage depends on sample size $n$ and true proportion $p$:
* When $n$ is small or $p$ is close to $0$ or $1$, the discrete binomial distribution is skewed and the CLT approximation breaks down, so actual coverage can fall well below $95\%$ (**Options 2 & 4 are true**).
* Increasing the number of simulations merely estimates the *true finite-$n$ coverage* more precisely—it does **not** make that coverage equal $95\%$ (**Option 3 is false**).
* Only as the sample size $n \to \infty$ does the normal approximation become exact and coverage converge to $95\%$ (**Option 1 is true**).



---

### **Question 5** *(Already Correct)*

**The difference between $\mu$ and $\bar{x}$**

* **Options:**
1. $\mu$ is observed, $\bar{x}$ is conceptual
2. Both are the mean, hence they are equal
3. $\bar{x}$ is estimated, $\mu$ is observed
4. $\mu$ is a population parameter, $\bar{x}$ is a sample parameter


* **Correct Answer:** **Option 4 — $\mu$ is a population parameter, $\bar{x}$ is a sample parameter** *(or sample statistic)*
* **Explainer:** $\mu$ denotes the fixed, typically unobserved theoretical mean of the entire population, whereas $\bar{x}$ is the empirical mean computed from an observed sample used to estimate $\mu$.

---

### **Quick Answer Key**

| Q# | Status | Position | Correct Answer(s) |
| --- | --- | --- | --- |
| **Q1** | Keep | **1st** | `.50` |
| **Q2** | Keep | **1st** | $e^5$ |
| **Q3** | Keep | **4th** | $e^{5 + 1/2}$ |
| **Q4** | **Select 3** | **1st, 2nd, 4th** | As $n \to \infty$, close to 95%; May not be 95% if $n$ is small; May not be 95% because CLT may not be a good approximation for $(n, p)$. |
| **Q5** | Keep | **4th** | $\mu$ is a population parameter, $\bar{x}$ is a sample parameter |
