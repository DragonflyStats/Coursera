Here are the correct answers, option orderings, and brief explanations for all 3 questions:

---

### **Question 1**

**What type of data does a Bar Chart best represent?**

* **Options:**
* **A** *(1st)* — Location Data
* **B** *(2nd)* — Numerical
* **C** *(3rd)* — Categorical
* **D** *(4th)* — None of the above


* **Correct Answer:** **C *(3rd option)* — Categorical**
* **Explanation:** Bar charts compare discrete **categorical** groups or labels using rectangular bars whose lengths are proportional to their values or counts.

---

### **Question 2**

**What are the total number of columns in the `features` dataframe after applying one hot encoding to columns `Orbit`, `LaunchSite`, `LandingPad` and `Serial`?**
*(Here the `features` dataframe consists of the columns: `'FlightNumber'`, `'PayloadMass'`, `'Orbit'`, `'LaunchSite'`, `'Flights'`, `'GridFins'`, `'Reused'`, `'Legs'`, `'LandingPad'`, `'Block'`, `'ReusedCount'`, `'Serial'`.)*

* **Options:**
* **A** *(1st)* — 120
* **B** *(2nd)* — 80
* **C** *(3rd)* — 83
* **D** *(4th)* — 96


* **Correct Answer:** **B *(2nd option)* — 80**
* **Explanation:** Starting from the 12 columns in `features`, the 8 numeric/Boolean columns remain unchanged, while `pd.get_dummies()` expands the 4 categorical columns into their unique categories across the 90 Falcon 9 launches:


* `Orbit`: **11** unique categories


* `LaunchSite`: **3** unique categories


* `LandingPad`: **5** unique categories


* `Serial`: **53** unique categories


* **Total columns:** $8 + 11 + 3 + 5 + 53 = \mathbf{80}$ columns.



---

### **Question 3**

**The `catplot` code to show the scatterplot of `FlightNumber` vs `LaunchSite` with x as `FlightNumber`, and y to `LaunchSite` and hue to `'Class'` is:**

* **Options:**
* **A** *(1st)* — `sns.catplot(y="LaunchSite",x="FlightNumber",hue="Class", data=df, aspect = 1,kind=’cat’)`
* **B** *(2nd)* — `sns.catplot(y="LaunchSite",x="FlightNumber",hue="Class", data=df, aspect = 1)`
* **C** *(3rd)* — `sns.catplot(y="LaunchSite",x="FlightNumber",hue="Class", data=df, aspect = 1,kind=’scatter’)`
* **D** *(4th)* — `sns.catplot(y="LaunchSite",x="FlightNumber",hue="Class", col=”Class”, data=df, aspect = 1)`


* **Correct Answer:** **B *(2nd option)* — `sns.catplot(y="LaunchSite",x="FlightNumber",hue="Class", data=df, aspect = 1)**`
* **Explanation:** In Seaborn, `sns.catplot()` uses `kind="strip"` (a categorical scatterplot) by default—neither `kind='cat'` nor `kind='scatter'` is a valid `catplot` argument, and `col="Class"` would split the plot into separate side-by-side facets instead of a single combined chart.

---

### **Quick Answer Key**

| Question | Option Letter & Position | Correct Answer |
| --- | --- | --- |
| **Q1** | **C** *(3rd)* | **Categorical** |
| **Q2** | **B** *(2nd)* | **80** |
| **Q3** | **B** *(2nd)* | **`sns.catplot(y="LaunchSite",x="FlightNumber",hue="Class", data=df, aspect = 1)`** |

**Compact Sequence:** `1: C | 2: B | 3: B`
