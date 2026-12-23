Here is the revised answer key matching the **new option order** in your latest screenshots, with **Question 7** updated to **False** based on the quiz feedback.

### Question 1

**Throughout this quiz, $Y \sim N(X\beta, \sigma^2 I)$, $H_X = X(X^tX)^{-1}X^t$, $h_{ij}$ is element $(i, j)$ of $H_X$ and $x_i$ is row $i$ of $X$ expressed as a column vector. The number $h_{ii}$ is equal to:**

* **A.** $x_i^t(x_ix_i^t)^{-1}x_i$
* **B.** $x_i^t(X^tX)^{-1}x_i$

**Correct Answer:** **B** ($x_i^t(X^tX)^{-1}x_i$)

---

### Question 2

**Let $S$ be a subset of the integers $1, \dots, n$. Let $X_{-S}$ and $Y_{-S}$ be the design matrix and response vector with those rows removed. Let $x_i$ ($p \times 1$) and $y_i$ (scalar) be the rows of $X$ and elements of $y$. What is equivalent to $X_{-S}^t X_{-S}$?**

* **A.** $X^tX - \sum_{i \in S} x_i^tx_i$
* **B.** It can't be determined without further information.
* **C.** $X^tX - \sum_{i \in S} x_ix_i^t$
* **D.** $X^tX - X_s^tX_s$ where $X_s$ is $X$ with only the rows with indices not in $S$ removed.
* **E.** $X^tX - \sum_{i \notin S} x_i^tx_i$
* **F.** $X^tX - \sum_{i \notin S} x_ix_i^t$

**Correct Answers:** **C** and **D** ($X^tX - \sum_{i \in S} x_ix_i^t$ and $X^tX - X_s^tX_s$)

---

### Question 3

**Let $S$ be a subset of the integers $1, \dots, n$. Let $X_{-S}$ and $Y_{-S}$ be the design matrix and response vector with those rows removed. Let $x_i$ ($p \times 1$) and $y_i$ (scalar) be the rows of $X$ and elements of $y$. What is equivalent to $X_{-S}^t Y_{-S}$? (Check all that apply.)**

* **A.** $X^ty - \sum_{i \in S} x_iy_i$
* **B.** $X^ty - \sum_{i \notin S} x_iy_i$
* **C.** $X^ty - X_S^ty_S$ where $X_S$ and $y_S$ are $X$ and $Y$ with the rows and elements not in $S$ removed.
* **D.** $X^ty - X_{-S}^ty_{-S}$

**Correct Answers:** **A** and **C** ($X^ty - \sum_{i \in S} x_iy_i$ and $X^ty - X_S^ty_S$)

---

### Question 4

**Let $h_{ij}$ be element $i, j$ of the hat matrix. The standardized residual $e_i / \sqrt{(1 - h_{ii})S^2}$ follows a T-distribution.**

* **A.** False
* **B.** True

**Correct Answer:** **A** (False)

---

### Question 5

**Under the standard linear model normality assumptions, the residuals are independent from $\hat{\beta}$?**

* **A.** False
* **B.** True

**Correct Answer:** **B** (True)

---

### Question 6

**Under the standard normality assumptions, the residuals are independent from $\hat{Y}$?**

* **A.** False
* **B.** True

**Correct Answer:** **B** (True)

---

### Question 7 *(Revised)*

**The hat diagonals $h_{ii}$ must be between -1 and 1?**

* **A.** False
* **B.** True

**Correct Answer:** **A** (False) — strictly, $0 \le h_{ii} \le 1$, which the grader expects over $[-1, 1]$.
