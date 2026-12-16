## Course Overview & Academic Positioning

* **Course Title:** Mathematical Biostatistics Boot Camp 2
* **Institution:** Johns Hopkins University (Bloomberg School of Public Health)
* **Specialization Context:** Course 2 of 4 in the *Advanced Statistics for Data Science Specialization* (building directly on *Mathematical Biostatistics Boot Camp 1* and preceding *Advanced Linear Models for Data Science 1: Least Squares* and *Advanced Linear Models for Data Science 2: Statistical Linear Models*)
* **Instructor:** Brian Caffo, PhD (Professor, Department of Biostatistics)
* **Academic Level:** Introductory graduate / advanced undergraduate level
* **Passing Requirement:** Pass all four module-level graded quizzes

### Course Description & Prerequisites

This course develops fundamental concepts in data analysis and statistical inference, centering on hypothesis testing for one and two independent samples, comparative inference for binomial proportions, discrete contingency table methods, and classical non-parametric statistics. Designed for students with foundational training in probability, distributions, likelihoods, and basic calculus (covered in *Mathematical Biostatistics Boot Camp 1*), it blends formal mathematical derivations—such as the Delta Method, hypergeometric exact tests, and asymptotic chi-squared approximations—with Monte Carlo simulation techniques in R.

---

## Detailed Module-by-Module Syllabus

### Module 1: Hypothesis Testing

* **Module Overview:** Introduces the mathematical framework of statistical hypothesis testing across one- and two-group settings. Covers null and alternative hypotheses, Type I and Type II error rates, rejection regions, two-sided testing, the duality between confidence intervals and $p$-values, statistical power calculations, Monte Carlo simulation of $t$-tests, matched-pair versus two-independent-group tests, and regression to the mean.
* **Curriculum Components (12 Videos, 1 Reading):**
1. *Syllabus* (Reading • 10 min)
2. *Hypothesis Testing* (Video • 1 min)
3. *More Hypothesis Testing* (Video • 12 min)
4. *General Rules of Hypothesis Testing* (Video • 13 min)
5. *Two-sided Tests* (Video • 9 min)
6. *Confidence Intervals & P Values* (Video • 13 min)
7. *Power* (Video • 2 min)
8. *Calculating Power* (Video • 8 min)
9. *T Tests & Monte Carlo* (Video • 14 min)
10. *Two Sample Tests - Matched Data I* (Video • 6 min)
11. *Two Sample Tests - Matched Data II* (Video • 8 min)
12. *Two Sample Tests - Regression to the Mean* (Video • 12 min)
13. *Two Sample Tests - Two Independent Groups* (Video • 17 min)


* **Practice & Graded Assessments:**
* *Module 1 Homework* (Practice Assignment • 30 min • Not counted toward final grade)
* *Module 1 Quiz* (Graded Assignment)



---

### Module 2: Two Binomials

* **Module Overview:** Examines hypothesis tests and interval estimation procedures for comparing two independent binomial populations. Covers score statistics, exact conditional tests, comparative metrics of association—risk difference, relative risk (RR), and odds ratio (OR)—and derives the **Delta Method** to establish asymptotic variances and confidence intervals for non-linear functions of estimators.
* **Curriculum Components (8 Videos):**
1. *Two Sample Binomial Tests - Score Statistic* (Video • 14 min)
2. *Two Sample Binomial Tests - Exact Tests* (Video • 9 min)
3. *Two Sample Binomial Tests - Comparing 2 Binomial Proportions* (Video • 17 min)
4. *Relative Risks & Odds Ratios - Relative Measures* (Video • 4 min)
5. *Relative Risks & Odds Ratios - The Relative Risk* (Video • 8 min)
6. *Relative Risks & Odds Ratios - The Odds Ratio* (Video • 7 min)
7. *Delta Method* (Video • 4 min)
8. *Delta Method & Derivation* (Video • 9 min)


* **Practice & Graded Assessments:**
* *Module 2 Homework* (Practice Assignment)
* *Module 2 Quiz* (Graded Assignment)



---

### Module 3: Discrete Data Settings

* **Module Overview:** Focuses on exact and large-sample statistical testing for categorical count data and contingency tables. Develops Fisher's exact test from the hypergeometric distribution alongside Monte Carlo permutation approximations, and derives Pearson's chi-squared framework ($\sum \frac{(O - E)^2}{E}$) for testing independence, homogeneity across multi-way tables, and goodness of fit.
* **Curriculum Components (7 Videos):**
1. *Fisher's Exact Test* (Video • 11 min)
2. *Hyper-Geometric Distribution* (Video • 8 min)
3. *Fisher's Exact Test in Practice & Monte Carlo* (Video • 16 min)
4. *Chi Squared Testing* (Video • 16 min)
5. *Testing Independence* (Video • 10 min)
6. *Generalization* (Video • 22 min)
7. *Goodness of Fit Testing* (Video • 11 min)


* **Practice & Graded Assessments:**
* *Module 3 Homework* (Practice Assignment • 30 min)
* *Module 3 Quiz* (Graded Assignment)



---

### Module 4: Techniques

* **Module Overview:** Synthesizes specialized biostatistical methods for stratified and paired categorical tables alongside classical non-parametric rank procedures and Poisson count inference. Covers confounding adjustment via weighting and the Cochran–Mantel–Haenszel (CMH) test, case–control sampling and exact odds ratio inference, matched $2 \times 2$ tables (marginal homogeneity and McNemar's test), non-parametric location tests (sign, Wilcoxon signed-rank, and Wilcoxon rank-sum tests), and Poisson likelihoods and $p$-values.
* **Curriculum Components (16 Videos):**
1. *Simpson's Paradox* (Video • 7 min)
2. *Simpson's Paradox, more examples* (Video • 9 min)
3. *Weighting* (Video • 8 min)
4. *CMH test* (Video • 15 min)
5. *Case Control Sampling* (Video • 13 min)
6. *Exact inference for The Odds Ratio* (Video • 8 min)
7. *Matched 2x2 Tables* (Video • 3 min)
8. *Dependence and Marginal Homogeneity* (Video • 8 min)
9. *Estimation of the Marginal Difference in Proportions* (Video • 4 min)
10. *Odds and Ends for Matched 2x2 Tables* (Video • 14 min)
11. *the sign test* (Video • 7 min)
12. *the sign rank test* (Video • 10 min)
13. *the rank sum test* (Video • 12 min)
14. *Poisson distribution* (Video • 9 min)
15. *Poisson likelihood* (Video • 9 min)
16. *Poisson P-value calculation* (Video • 7 min)


* **Practice & Graded Assessments:**
* *Module 4 Homework* (Practice Assignment • 30 min)
* *Module 4 Quiz* (Graded Assignment)



---

## Course Summary Roadmap

| Module | Title | Core Mathematical & Statistical Focus | Instructional Load | Graded Deliverable |
| --- | --- | --- | --- | --- |
| **Module 1** | Hypothesis Testing | Null/alternative hypotheses, Type I/II errors, $p$-values, power, $t$-tests, Monte Carlo, matched vs. independent samples, regression to the mean | 12 videos (~2h 01m), 1 reading (10m) | Module 1 Quiz |
| **Module 2** | Two Binomials | Two-sample proportion tests, score & exact tests, risk difference, relative risk, odds ratio, Delta Method | 8 videos (~1h 14m) | Module 2 Quiz |
| **Module 3** | Discrete Data Settings | Fisher's exact test, hypergeometric distribution, Pearson's $\chi^2$ test ($\sum (O-E)^2/E$), independence & goodness-of-fit | 7 videos (~1h 38m) | Module 3 Quiz |
| **Module 4** | Techniques | Simpson's paradox, CMH test, case–control odds ratios, matched $2 \times 2$ tables (McNemar's), sign & Wilcoxon tests, Poisson inference | 16 videos (~2h 32m) | Module 4 Quiz |
