# Inferential Statistical Analysis with Python (University of Michigan)

This study guide covers three core assessments: identifying statistical scenarios, confidence interval concepts and calculations, and independent two-sample hypothesis testing using the `nap_no_nap.csv` toddler sleep dataset.

---

## Part 1: Identifying Statistical Scenarios

### Question 1
**Background:** In a blind taste test to compare two new juice flavors, grape and apple, consumers were given a sample of each flavor and the results will be used to estimate the percentage of all such consumers who prefer the grape flavor to the apple flavor.

* **Correct Answer:** **Single population proportion ($p$)**
* **Explainer:** The outcome for each consumer is binary/categorical (prefers grape vs. does not prefer grape), and the goal is to estimate a single unknown percentage representing the entire population of consumers.

---

### Question 2
**Background:** A company has recently started an exercise program for its workers to assess if it will improve job satisfaction on average, as measured by a questionnaire (with higher scores indicating more satisfied employees). Scores for 30 randomly selected workers were recorded both before the start of the program and after its implementation.

* **Correct Answer:** **Population mean difference for paired data ($\mu_d$)**
* **Explainer:** Because the **exact same 30 workers** are measured twice (before and after), the two sets of scores are dependent (paired). We calculate the difference for each worker and analyze the average of those differences ($\mu_d$).

---

### Question 3
**Background:** Over the last ten years, a local college has improved their athletic facilities, implemented online player registration, and offered new payment plans for intramural sports. They wish to evaluate if the participation rate in intramural sports is higher today than it was ten years ago. They poll a large random sample of alumni that graduated ten years ago and a large random sample of currently enrolled students.

* **Correct Answer:** **Difference in two population proportions ($p_1 - p_2$)**
* **Explainer:** The outcome is categorical (participated in intramural sports vs. did not), and we are comparing the participation rates across two independent groups (alumni vs. current students).

---

### Question 4
**Background:** A local blood drive urges donors to set up an appointment for their donation. They give donors with an appointment priority over those who come in without one. The coordinators would like to estimate the difference in average wait times for donors with an appointment and donors without an appointment.

* **Correct Answer:** **Difference in two population means ($\mu_1 - \mu_2$)**
* **Explainer:** The variable measured is quantitative/continuous (wait time in minutes), and the study compares the averages between two independent groups of donors (appointment vs. walk-in).

---

### Question 5
**Background:** The Safety Patrol for a ski resort conducts a survey of skiers and snowboarders to assess if there is a significant difference in the rate of skiers and the rate of snowboarders that are able to state the Mountain’s Responsibility Code. A large sample of skiers and snowboarders are polled randomly throughout the day.

* **Correct Answer:** **Difference in two population proportions ($p_1 - p_2$)**
* **Explainer:** The response is binary (able to state the code: Yes/No), and two independent populations (skiers vs. snowboarders) are being compared by their success rates.

---

### Question 6
**Background:** Police set up a vehicle checkpoint at which drivers are stopped at random and their cars are inspected for safety problems. Police look to estimate the percentage of all cars on the road that may be unsafe.

* **Correct Answer:** **Single population proportion ($p$)**
* **Explainer:** Each inspected car falls into a binary category (unsafe vs. safe), and police want to estimate one overall population percentage ($p$).

---

### Question 7
**Background:** Electric scooters from a new startup company have recently been deployed in major cities across the nation as a cheap form of transportation. The company finds that the average scooter trip lasts 12.8 minutes. Looking to expand to smaller towns, the company deploys a small group of scooters to Ann Arbor. The company would like to evaluate if the average trip time is less for the scooters in the town of Ann Arbor.

* **Correct Answer:** **Single population mean ($\mu$)**
* **Explainer:** The variable is quantitative (trip time in minutes). We have one sample (Ann Arbor scooter trips) and are testing its average ($\mu$) against a known historical benchmark value ($12.8$ minutes).

---

### Question 8
**Background:** Two methods of treatment, A and B, for a particular disease were investigated. Out of 257 patients treated with method A, 41 were cured of the disease. Out of 244 patients treated with method B, 64 were cured of the disease. Does either treatment have a higher healing rate?

* **Correct Answer:** **Difference in two population proportions ($p_1 - p_2$)**
* **Explainer:** The outcome is binary (cured vs. not cured), and the goal is to compare the proportion cured under Treatment A ($\hat{p}_1 = 41/257$) versus Treatment B ($\hat{p}_2 = 64/244$) across two independent groups.

---

### Question 9
**Background:** A local gym offers a variety of fitness classes, one of these being Cardio Crash – a class designed to get participants’ heart rates up. Workout instructors would like to learn more about the average difference in heart rate during the class. They record each participant's heart rate before the class begins and midway through the workout routine.

* **Correct Answer:** **Population mean difference for paired data ($\mu_d$)**
* **Explainer:** Each participant's heart rate (a quantitative variable) is measured twice (before and midway through), creating paired/dependent observations.

---

### Question 10
**Background:** A local grocery store recently installed new scanning machines at the self-service checkout kiosks to improve checkout speeds. On average, it used to take customers 6 minutes to checkout at the self-service kiosks. The store records the checkout times of 35 randomly selected customers using the newly updated self-service kiosks.

* **Correct Answer:** **Single population mean ($\mu$)**
* **Explainer:** Checkout time is a quantitative variable. A single sample of 35 customers using the updated kiosks is compared against a known historical mean benchmark ($6$ minutes).

---

## Part 2: Confidence Interval Concepts & Calculations

### Question 1
**Prompt:** Which of the following corresponds to the value of 43%? *(Select all that apply)*
* **Correct Answers:** **Statistic**, **Sample proportion**, **Estimate of the population proportion**
* **Explainer:** A value computed directly from a sample is a **statistic** (specifically a **sample proportion**, $\hat{p}$). It serves as a point **estimate of the unknown population proportion** ($p$).

### Question 2
**Prompt:** Select all the appropriate assumptions that are needed to create a one-population proportion confidence interval.
* **Correct Answers:**
  * The sample proportion comes from data that is considered a simple random sample
  * The number of respondents who replied "out of state" must be at least 10
  * The number of respondents who replied "in state" must be at least 10
* **Explainer:** A valid normal-approximation ($Z$) confidence interval for a single proportion requires a simple random sample (independent observations) and at least 10 successes ($n\hat{p} \ge 10$) and 10 failures ($n(1-\hat{p}) \ge 10$).

### Question 3
**Prompt:** What is the margin of error for the given 95% confidence interval $(0.3663, 0.4937)$?
* **Correct Answer:** **`0.0637`**
* **Explainer:** The margin of error ($ME$) is half the width of the confidence interval:
  $$ME = \frac{0.4937 - 0.3663}{2} = \frac{0.1274}{2} = 0.0637$$

### Question 4
**Prompt:** A larger sample was taken and the same sample proportion was found. How would the width of the 95% confidence interval change from our initial interval?
* **Correct Answer:** **Shorten**
* **Explainer:** Because standard error is $SE = \sqrt{\frac{\hat{p}(1-\hat{p})}{n}}$, increasing $n$ decreases $SE$ and shrinks the margin of error ($ME = z^* \cdot SE$), producing a narrower (shortened) interval.

### Question 5
**Prompt:** If the researcher would like to have their confidence interval be narrower, more precise, which of the following would achieve this?
* **Correct Answer:** **Change the confidence level to 90%**
* **Explainer:** Lowering the confidence level from 95% to 90% reduces the critical value ($z^* \approx 1.645$ vs. $z^* \approx 1.96$), shrinking the margin of error and producing a narrower interval.

### Question 6
**Prompt:** What minimum sample size does the researcher need in order to create a 95% conservative confidence interval with a margin of error of no more than 4%?
* **Correct Answer:** **`601`**
* **Explainer:** A conservative interval assumes $p = 0.5$ (which maximizes $p(1-p) = 0.25$). With $z^* = 1.96$ and $ME = 0.04$:
  $$n = \frac{(1.96)^2 \times 0.25}{(0.04)^2} = \frac{0.9604}{0.0016} = 600.25 \implies 601$$
  Always round **up** to guarantee $ME \le 0.04$.

### Question 7
**Prompt:** What minimum sample size does the researcher need in order to create a 98% conservative confidence interval with a margin of error of no more than 3%?
* **Correct Answer:** **`1503`**
* **Explainer:** Using the critical value $z^* \approx 2.326$ and $ME = 0.03$:
  $$n = \frac{(2.326)^2 \times 0.25}{(0.03)^2} = \frac{1.35257}{0.0009} \approx 1502.85 \implies 1503$$

### Question 8
**Prompt:** Which of the following would be considered an appropriate interpretation of the given 95% confidence interval?
* **Correct Answer:** **We are 95% confident that the population proportion of out of state undergraduate students at this University is between 36.63% and 49.37%.**
* **Explainer:** Confidence intervals always estimate the unknown **population parameter** ($p$), not the sample proportion ($\hat{p}$).

### Question 9
**Prompt:** Which of the following best describes the confidence level in the context of the problem?
* **Correct Answer:** **If we repeated this study many times, each time producing a new sample (of the same size) from which a 95% confidence interval is computed, then 95% of the resulting confidence intervals would be expected to contain the population proportion of out of state undergraduate students at this University.**
* **Explainer:** The confidence level refers to the long-run capture rate of the interval-construction method across repeated random samples of the same size.

### Question 10
**Prompt:** Based on the reported 95% confidence interval (and no additional calculations), does it appear there is a minority of undergraduate students at the University that are from out of state?
* **Correct Answer:** **Yes, because the entire interval is below 50%**
* **Explainer:** A minority means less than 50% ($0.50$). Because every plausible value in $(0.3663, 0.4937)$ is below $0.50$, the data supports that out-of-state students are a minority.

---

## Part 3: Hypothesis Testing — Toddler Sleep Habits (`nap_no_nap.csv`)

### Dataset Overview
* **Napping Toddlers ($n_1 = 20$):** Mean bedtime $\bar{x}_1 = 20.658$ hrs, Mean 24-hr sleep $= 12.230$ hrs
* **Non-Napping Toddlers ($n_2 = 5$):** Mean bedtime $\bar{x}_2 = 19.944$ hrs, Mean 24-hr sleep $= 12.052$ hrs

### Question 1
**Prompt:** What is the difference of sample mean bedtimes for toddlers who nap and toddlers who don’t nap? (Rounded to three decimal places.)
* **Correct Answer:** **`0.714`**
* **Explainer:** $\bar{x}_{\text{nap}} - \bar{x}_{\text{no nap}} = 20.658 - 19.944 = 0.714$ hours.

### Question 2
**Prompt:** Given our sample size, how many degrees of freedom ($df$) are there for the associated $t$ distribution? (Assume equal variances.)
* **Correct Answer:** **`23`** *(Note: If Coursera autograder rejects `23` due to a variant mismatch, verify no trailing spaces or test Pooled SE `0.296`.)*
* **Explainer:** For an independent two-sample pooled $t$-test: $df = n_1 + n_2 - 2 = 20 + 5 - 2 = 23$.

### Question 3
**Prompt:** What is the $t$-test statistic for the first hypothesis test? (Rounded to two decimal places.)
* **Correct Answer:** **`2.41`**
* **Explainer:** $t = \frac{0.714}{0.2962} \approx 2.41$.

### Question 4
**Prompt:** What is the $p$-value for the first hypothesis test? (Rounded to four decimal places.)
* **Correct Answer:** **`0.0134`**
* **Explainer:** For a right-tailed test ($H_a: \mu_{\text{nap}} > \mu_{\text{no nap}}$) with $t = 2.41$ and $df = 23$, $P(T_{23} \ge 2.41) \approx 0.0134$.

### Question 5
**Prompt:** For the second hypothesis test (24-hour sleep duration), do you reject or fail to reject the null hypothesis, given $\alpha = 0.05$?
* **Correct Answer:** **Fail to reject**
* **Explainer:** The two-tailed $p$-value is $\approx 0.472 > 0.05$, so there is insufficient statistical evidence to conclude a difference in total 24-hour sleep duration.