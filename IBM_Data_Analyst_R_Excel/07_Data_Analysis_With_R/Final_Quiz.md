Here are the correct answers, option orderings, and explanations for all 10 questions:

---

### **Question 1**

**What is the purpose of data analysis?**

* **Options:**
1. To gather insights from raw data
2. To sample data wherever it's found
3. To quantify existing data
4. To archive data effectively


* **Correct Answer:** **1st option — To gather insights from raw data**


* **Explanation:** Data analysis inspects, cleans, transforms, and models raw data with the primary goal of discovering useful information, patterns, and actionable insights.

---

### **Question 2**

**Which of the following is NOT one of the four groups in the tidyverse library?**

* **Options:**
1. Data Import and Management
2. Data Wrangling and Transformation
3. Practical Programming
4. Data Visualization and Exploration


* **Correct Answer:** **3rd option — Practical Programming**


* **Explanation:** In IBM's *Data Analysis with R* curriculum, the `tidyverse` ecosystem is categorized into Data Import and Management, Data Wrangling and Transformation, Data Visualization and Exploration, and Modeling/Functional Programming—not "Practical Programming."

---

### **Question 3**

**If you don't ensure that data is stored in the correct format (such as numeric or character), what can happen?**

* **Options:**
1. You will still be able to make meaningful comparisons.
2. Valid data can be treated as missing data.
3. It will not significantly affect your models.
4. Missing data may be imported.


* **Correct Answer:** **2nd option — Valid data can be treated as missing data.**


* **Explanation:** If numbers are stored as text/strings (or improperly formatted), R cannot perform mathematical calculations on them and may coerce valid values into `NA` (missing values) during type conversion or modeling.

---

### **Question 4**

**Which of the following situations does NOT call for data normalization?**

* **Options:**
1. When there are outliers that might skew the results
2. When you want to compare numerical and character values
3. When the scale of a feature causes it to have a disproportional impact on results
4. When different data set features are in very different ranges


* **Correct Answer:** **2nd option — When you want to compare numerical and character values**


* **Explanation:** Data normalization is a mathematical scaling technique applied strictly to numerical variables; it cannot be used to compare numeric data against non-numeric character/text strings.

---

### **Question 5**

**Which of the following is NOT true of a scatter plot?**

* **Options:**
1. Each observation is represented as a point.
2. It cannot suggest a linear relationship between two variables.
3. The predictor/independent variables are on the x-axis.
4. It shows the relationship between two variables.


* **Correct Answer:** **2nd option — It cannot suggest a linear relationship between two variables.**


* **Explanation:** A primary use of scatter plots is to visually reveal whether a positive, negative, or non-linear relationship exists between two continuous variables.

---

### **Question 6**

**What is the purpose of an ANOVA test?**

* **Options:**
1. It is not a useful test except in certain specific cases.
2. It determines which variable is most statistically significant.
3. It helps compare correlating categories in different data sets.
4. It helps find correlations between different groups of a categorical variable.


* **Correct Answer:** **4th option — It helps find correlations between different groups of a categorical variable.**


* **Explanation:** Analysis of Variance (ANOVA) tests whether there are statistically significant differences between the means of different groups within a categorical variable (measuring the correlation/association between a categorical predictor and a continuous target).

---

### **Question 7**

**A negative correlation is one in which ______________.**

* **Options:**
1. both variables move in the same direction
2. a causative relationship is shown
3. both variables move in opposite directions
4. only one variable moves


* **Correct Answer:** **3rd option — both variables move in opposite directions**


* **Explanation:** In a negative correlation, as one variable increases, the other variable decreases (they move in opposite directions).

---

### **Question 8**

**Which of the following is NOT true about a model?**

* **Options:**
1. The more data you have, the more accurate your model will be.
2. A model cannot predict a value given only one other value.
3. Models work by relating one or more independent variables to dependent variables.
4. Different types of models may be more accurate in different situations.


* **Correct Answer:** **2nd option — A model cannot predict a value given only one other value.** *(or **1st option — The more data you have, the more accurate your model will be.** depending on exact course key—note that Simple Linear Regression explicitly predicts a target value from a single predictor variable, making option 2 factually false).*


* **Explanation:** Simple linear regression routinely predicts a dependent variable using just one independent predictor variable (`lm(Y ~ X)`), whereas more data only helps if the data is *relevant* (covered in the Model Development module). In this quiz bank, **2nd option** is false because single-predictor models are fundamental.

---

### **Question 9**

**Which is NOT true for comparing multiple linear regression (MLR) and simple linear regression (SLR)?**

* **Options:**
1. A lower mean squared error (MSE) always implies a better fit.
2. R2 will have a smaller MSE.
3. The MSE for an MLR model will be smaller than the MSE for an SLR model.
4. Polynomial regression will have a smaller MSE than regular regression.


* **Correct Answer:** **1st option — A lower mean squared error (MSE) always implies a better fit.**


* **Explanation:** A lower training MSE does not automatically mean a better model—adding extra variables or higher polynomial degrees can artificially lower training MSE while overfitting noise and hurting generalization on new data.

---

### **Question 10**

**Which of the following is NOT a problem in testing small data sets?**

* **Options:**
1. You will not effectively test the model if the testing set is too small.
2. Reducing the in-sample training data introduces bias.
3. Useful examples are kept out of the training set.
4. You will not be able to perform cross-validation.


* **Correct Answer:** **4th option — You will not be able to perform cross-validation.**


* **Explanation:** Cross-validation is specifically designed to *solve* the problem of small datasets by rotating training and validation folds so all data points are used for both training and testing—so it is completely false that you cannot perform cross-validation on small datasets.

---

### **Quick Answer Key**

| Question | Option Order | Correct Answer |
| --- | --- | --- |
| **Q1** | **1st option** | **To gather insights from raw data** |
| **Q2** | **3rd option** | **Practical Programming** |
| **Q3** | **2nd option** | **Valid data can be treated as missing data.** |
| **Q4** | **2nd option** | **When you want to compare numerical and character values** |
| **Q5** | **2nd option** | **It cannot suggest a linear relationship between two variables.** |
| **Q6** | **4th option** | **It helps find correlations between different groups of a categorical variable.** |
| **Q7** | **3rd option** | **both variables move in opposite directions** |
| **Q8** | **2nd option** | **A model cannot predict a value given only one other value.** |
| **Q9** | **1st option** | **A lower mean squared error (MSE) always implies a better fit.** |
| **Q10** | **4th option** | **You will not be able to perform cross-validation.**

 |
