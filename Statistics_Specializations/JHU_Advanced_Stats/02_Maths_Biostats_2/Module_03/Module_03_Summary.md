## Module 3

**Module 3: Discrete Data Settings** (from Johns Hopkins University's *Mathematical Biostatistics Boot Camp 2*, Course 2 of 4 in the *Advanced Statistics for Data Science Specialization*) develops exact and large-sample statistical inference methods for categorical count data and contingency tables.

### **Core Mathematical Topics & Curriculum**

* **Exact Conditional Inference & The Hypergeometric Distribution:**
* *Fisher's Exact Test* (11 min video), *Hyper-Geometric Distribution* (8 min video), and *Fisher's Exact Test in Practice & Monte Carlo* (16 min video).
* Conditions on fixed row and column marginal totals in $2 \times 2$ contingency tables to derive the hypergeometric null distribution $P(X = x) = \frac{\binom{n_{1+}}{x}\binom{n_{2+}}{n_{+1} - x}}{\binom{n_{++}}{n_{+1}}}$ for Fisher's exact test, contrasting one-sided and two-sided $p$-value definitions and demonstrating Monte Carlo permutation simulation in R for larger multi-way tables where exact enumeration is computationally intensive.


* **Pearson's Chi-Squared Testing ($\chi^2$):**
* *Chi Squared Testing* (16 min video), *Testing Independence* (10 min video), *Generalization* (22 min video), and *Goodness of Fit Testing* (11 min video).
* Derives the canonical Pearson chi-squared test statistic:

$$X^2 = \sum \frac{(O - E)^2}{E}$$



where expected cell counts under independence or homogeneity are $E_{ij} = \frac{n_{i+} n_{+j}}{n_{++}}$, and establishes its asymptotic $\chi^2_{(R-1)(C-1)}$ reference distribution for $R \times C$ contingency tables as well as $\chi^2_{k - 1 - d}$ distributions for multinomial goodness-of-fit testing.



### **Assessments**

* **Module 3 Homework** (Practice Assignment • 30 min)
* **Module 3 Quiz** (Graded Assignment)
