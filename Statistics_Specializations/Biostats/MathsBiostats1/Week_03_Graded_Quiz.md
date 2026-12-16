### **Question 1**

**In a new population, a sample of 9 men yielded a sample average brain volume of 1,100cc and a standard deviation of 30cc. What is a 95% Student's T confidence interval for the mean brain volume in this new population?**

* **Options:**
1. About 1,077 to 1,123 cc
2. About 1,080 to 1,120 cc
3. About 1,131 to 1,169 cc
4. About 1,092 to 1,108


* **Correct Answer:** **Option 1 — About 1,077 to 1,123 cc**
* **Explainer:** With $n = 9$, degrees of freedom are $df = 9 - 1 = 8$, giving a two-sided $95\%$ critical value $t_{0.975, 8} = 2.306$. Calculating $\bar{X} \pm t_{0.975, 8} \frac{s}{\sqrt{n}} = 1,100 \pm 2.306 \times \frac{30}{\sqrt{9}} = 1,100 \pm 23.06$ yields **1,076.94 to 1,123.06 cc** (about **1,077 to 1,123 cc**).

---

### **Question 2**

**A diet pill is given to 9 subjects over six weeks. The average difference in weight (follow up - baseline) is -2 pounds. What would the standard deviation have to be for the 95% T confidence interval to lie entirely below 0?**

* **Options:**
1. Around 2.5 pounds or less
2. Around 2.2 pounds or less
3. Around 3.0 pounds or less
4. Around 2.4 pounds or less
5. Around 2.1 pounds or less
6. Around 2.6 pounds or less
7. Around 2.7 pounds or less
8. Around 2.9 pounds or less
9. Around 2.3 pounds or less
10. Around 2.0 pounds or less.
11. Around 2.8 pounds or less


* **Correct Answer:** **Option 6 — Around 2.6 pounds or less**
* **Explainer:** For the upper bound of the $95\%$ confidence interval ($df = 8$, $t_{0.975, 8} = 2.306$) to lie below $0$:

$$-2 + 2.306 \times \frac{s}{\sqrt{9}} < 0 \implies 2.306 \times \frac{s}{3} < 2 \implies s < \frac{6}{2.306} \approx \mathbf{2.6019\text{ pounds}}$$



*(Note: In your pasted text, "Around 2.6 pounds or less" was previously marked incorrect only if an earlier attempt selected a neighboring value, or if your exact browser instance uses a slightly rounded $t$-quantile; mathematically $6 / 2.306 = 2.6019$, making **Around 2.6 pounds or less** the exact analytical threshold).*

---

### **Question 3**

**Refer to the previous question. The interval wound up being [-3.5, -0.5] pounds. What can be said about the population mean weight loss at 95% confidence?**

* **Options:**
1. We can not rule out the possibility of no mean weight loss at 95% confidence.
2. There is support of mean weight gain at 95% confidence.
3. There is support at 95% confidence of mean weight loss.
4. We can not rule out the possibility of mean weight gain at 95% confidence.


* **Correct Answer:** **Option 3 — There is support at 95% confidence of mean weight loss.**
* **Explainer:** Because the difference is defined as $\text{follow-up} - \text{baseline}$ and the entire $95\%$ confidence interval $[-3.5, -0.5]$ lies strictly below $0$, every plausible value for the true mean weight change is negative, providing $95\%$ confidence support for mean weight loss.

---

### **Question 4**

**In an effort to improve efficiency, hospital administrators are evaluating a new triage system for their emergency room. In a validation study of the system, 5 patients were tracked in a mock ER under both the new and old triage system. Their waiting times were recorded. Would it be better to use an independent group or paired T confidence interval in this setting?**

* **Options:**
1. Independent group interval
2. A paired interval


* **Correct Answer:** **Option 2 — A paired interval**
* **Explainer:** Because the same 5 patients are measured twice (once under the old system and once under the new system), observations are correlated within subjects; a paired $t$-interval accounts for within-patient matching and removes between-patient baseline variability.

---

### **Question 5**

**Refer to the setting of the previous question. To further test the system, administrators selected 20 nights and randomly assigned the new triage system to be used on 10 nights and the standard system on the remaining 10 nights. They calculated the nightly median waiting time (MWT) to see a physician. The average MWT for the new system was 3 hours with a variance of 0.60 while the average MWT for the old system was 5 hours with a variance of 0.68. Give a 95% confidence interval estimate for the differences of the mean MWT associated with the new system. Assume a constant variance.**

* **Options:**
1. A mean decrease of between 3.68 and 0.32 hours.
2. A mean decrease of between 2.60 and 1.40 hours.
3. A mean decrease of between 2.75 and 1.25 hours.


* **Correct Answer:** **Option 3 — A mean decrease of between 2.75 and 1.25 hours.**
* **Explainer:** With $n_1 = n_2 = 10$ ($df = 18$, $t_{0.975, 18} = 2.1009$) and equal variance assumption, the pooled variance is $s_p^2 = \frac{9(0.60) + 9(0.68)}{18} = 0.64 \implies s_p = 0.8$. The interval for $\mu_{\text{new}} - \mu_{\text{old}}$ is:

$$(3 - 5) \pm 2.1009 \times 0.8 \sqrt{\frac{1}{10} + \frac{1}{10}} = -2 \pm 0.7517 = [-2.75,\; -1.25]$$



which corresponds to a **mean decrease of between 2.75 and 1.25 hours**.

---

### **Question 6**

**Suppose that you create a 95% T confidence interval. You then create a 90% interval using the same data. What can be said about the 90% interval with respect to the 95% interval?**

* **Options:**
1. The interval will be narrower.
2. The interval will be the same width.
3. The interval will be wider.
4. The interval will be centered at a different number.


* **Correct Answer:** **Option 1 — The interval will be narrower.**
* **Explainer:** Lowering the confidence level from $95\%$ to $90\%$ decreases the critical $t$-multiplier ($t_{0.95, df} < t_{0.975, df}$) while keeping the sample mean and standard error fixed, making the resulting interval narrower.

---

### **Question 7**

**Let distribution 1 be $N(\mu_1, \sigma_1^2)$ and distribution 2 be $N(\mu_2,\sigma_2^2)$. Let $x_{1,\alpha}$ and $x_{2,\alpha}$ be the $\alpha^{th}$ quantile from the two distributions, respectively. How are the two mathematically related?**

* **Options:**
1. There is no closed form relationship.
2. They are related via a parabola $x_{1,\alpha} = x_{2,\alpha}^2$
3. They are related as a line $x_{2,\alpha} = \mu_2 - \frac{\sigma_2}{\sigma_1} \mu_1 + \frac{\sigma_2}{\sigma_1}x_{1,\alpha}$
4. They are related by the identity line $x_{1,\alpha} = x_{2,\alpha}$


* **Correct Answer:** **Option 3 — They are related as a line $x_{2,\alpha} = \mu_2 - \frac{\sigma_2}{\sigma_1} \mu_1 + \frac{\sigma_2}{\sigma_1}x_{1,\alpha}$**
* **Explainer:** Expressing both $\alpha^{th}$ quantiles in terms of the standard normal quantile $z_\alpha$ gives $x_{1,\alpha} = \mu_1 + \sigma_1 z_\alpha$ and $x_{2,\alpha} = \mu_2 + \sigma_2 z_\alpha$. Solving the first equation for $z_\alpha = \frac{x_{1,\alpha} - \mu_1}{\sigma_1}$ and substituting into the second produces the exact linear relationship $x_{2,\alpha} = \mu_2 - \frac{\sigma_2}{\sigma_1}\mu_1 + \frac{\sigma_2}{\sigma_1}x_{1,\alpha}$.

---

### **Question 8**

**Consider data points $x_1,\ldots, x_n$. Imagine a probability mass function, so that a random variable $X$ from this distribution has $P(X = x_i) = p(x_i) = \frac{1}{n}$. This is the so-called bootstrap distribution. What is the mean of the bootstrap distribution?**

* **Options:**
1. It equals 1
2. The sample median of the data
3. The sample variance of the data
4. The sample mean of the data


* **Correct Answer:** **Option 4 — The sample mean of the data**
* **Explainer:** By definition of expected value for a discrete distribution assigning probability $\frac{1}{n}$ to each observed data point $x_i$, $E[X] = \sum_{i=1}^n x_i \cdot \frac{1}{n} = \bar{x}$, which is the sample mean of the observed data.

---

### **Question 9**

**Suppose we were to simulate a large number of standard normal random variables and a large number of exponential random variables. What would a plot of the exponential quantiles (horizontal axis) versus the standard normal quantiles (vertical axis) look like? Let $\Phi$ be the standard normal distribution function.**

* **Options:**
1. It will look like the function $f(x) = -\Phi^{-1}(-\log(1 - x))$ for $0\leq x \leq 1$.
2. It will look like the function $f(x) = \Phi^{-1}(1 - e^{-x})$ for $x > 0$.
3. It will look like the function $f(x) = x$ for $0 < x$
4. It will look like a straight line


* **Correct Answer:** **Option 2 — It will look like the function $f(x) = \Phi^{-1}(1 - e^{-x})$ for $x > 0$.**
* **Explainer:** In a Q–Q plot of exponential quantiles $x = F_{\text{exp}}^{-1}(p)$ against standard normal quantiles $y = \Phi^{-1}(p)$, substituting the exponential CDF $p = F_{\text{exp}}(x) = 1 - e^{-x}$ (valid for $x > 0$) directly into the standard normal quantile function yields $y = f(x) = \Phi^{-1}(1 - e^{-x})$.

---

### **Question 10**

**Let $F(x)$ be a distribution function. Notice that $G(x) = F(a^2x + b)$ is also a distribution function for $a \neq 0$. If you were to take large samples from $F$ and $G$, what must the QQ plot look like without knowing the specific values of $a$ and $b$?**

* **Options:**
1. A line.
2. An identity line.
3. The function $H(x) = F(a^2 F^{-1}(x) + b)$ for $0\leq x \leq 1$.
4. A parabola.


* **Correct Answer:** **Option 1 — A line.**
* **Explainer:** Setting $G(x_G) = F(x_F) = p$ gives $F(a^2 x_G + b) = F(x_F) \implies a^2 x_G + b = x_F$, so $x_G = \frac{1}{a^2}x_F - \frac{b}{a^2}$, which is a straight line with positive slope $1/a^2$ and intercept $-b/a^2$.

---

### **Question 11**

**Let your data be the two points $\{1, 3\}$. What is the bootstrap distribution of the sample mean?**

* **Options:**
1. The distribution puts probability 1/2 on the numbers 1 and 3 both.
2. The distribution puts probabilities 1/4 and 3/4 on 1 and 3, respectively.
3. The distribution puts probabilities 1/4, 1/2 and 1/4 on the numbers 1, 2 and 3, respectively


* **Correct Answer:** **Option 3 — The distribution puts probabilities 1/4, 1/2 and 1/4 on the numbers 1, 2 and 3, respectively**
* **Explainer:** Drawing $n = 2$ observations with replacement from $\{1, 3\}$ yields four equally likely resamples (each with probability $1/4$): $\{1, 1\}$ (mean $= 1$), $\{1, 3\}$ (mean $= 2$), $\{3, 1\}$ (mean $= 2$), and $\{3, 3\}$ (mean $= 3$), giving probabilities **$1/4$ on $1$**, **$1/2$ on $2$**, and **$1/4$ on $3$**.

---

### **Quick Answer Key**

| Q# | Position | Correct Answer |
| --- | --- | --- |
| **Q1** | **1st** | About 1,077 to 1,123 cc |
| **Q2** | **6th** | Around 2.6 pounds or less |
| **Q3** | **3rd** | There is support at 95% confidence of mean weight loss. |
| **Q4** | **2nd** | A paired interval |
| **Q5** | **3rd** | A mean decrease of between 2.75 and 1.25 hours. |
| **Q6** | **1st** | The interval will be narrower. |
| **Q7** | **3rd** | They are related as a line $x_{2,\alpha} = \mu_2 - \frac{\sigma_2}{\sigma_1} \mu_1 + \frac{\sigma_2}{\sigma_1}x_{1,\alpha}$ |
| **Q8** | **4th** | The sample mean of the data |
| **Q9** | **2nd** | It will look like the function $f(x) = \Phi^{-1}(1 - e^{-x})$ for $x > 0$. |
| **Q10** | **1st** | A line. |
| **Q11** | **3rd** | The distribution puts probabilities 1/4, 1/2 and 1/4 on the numbers 1, 2 and 3, respectively |
