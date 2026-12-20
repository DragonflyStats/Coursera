Here is the complete **Graded Quiz: Building Planning-Ready Spatial Datasets with GeoPandas** with every option labeled **A, B, C, and D**, followed by the correct answer(s) for each question.

---

### **Question 1**

**A county planning team wants to identify which city points fall inside each county so that each county can review its assigned cities. Which spatial join relationship should the analyst use?**

* **A.** County touches city
* **B.** County contains city
* **C.** County intersects city
* **D.** County overlaps city
* **Correct Answer:** **B**

---

### **Question 2**

**Before running a spatial join, which checks are essential? *(Select all that apply.)***

* **A.** Inspect for missing or invalid geometries
* **B.** Confirm both datasets use the same CRS
* **C.** Confirm geometry types
* **D.** Rename columns for clarity
* **Correct Answers:** **A, B, C**

---

### **Question 3**

**After completing a spatial join, your dataset will be displayed on a web map. What is the most important next step?**

* **A.** Reproject to EPSG:3857
* **B.** Aggregate city records
* **C.** Re-run the join
* **D.** Remove extra attributes
* **Correct Answer:** **A**

---

### **Question 4**

**You need one row per county showing the number of cities assigned to it. Which approach best supports this?**

* **A.** Sorting by county name
* **B.** Removing duplicate columns
* **C.** Changing the spatial predicate
* **D.** Grouping by a county identifier and counting records
* **Correct Answer:** **D**

---

### **Question 5**

**Which aggregation choices support planning analysis? *(Select all that apply.)***

* **A.** Counting cities per county
* **B.** Summing service-demand attributes
* **C.** Grouping by a unique territory identifier
* **D.** Averaging coordinate values
* **Correct Answers:** **A, B, C**

---

### **Question 6**

**Your aggregated totals appear unusually high after grouping. What is the most likely cause?**

* **A.** Duplicate records were included in aggregation
* **B.** Column formatting issues
* **C.** Too many attributes
* **D.** EPSG:3857 projection
* **Correct Answer:** **A**

---

### **Question 7**

**Which validation steps help confirm your service-territory dataset is planning-ready? *(Select all that apply.)***

* **A.** Confirm one row per territory after aggregation
* **B.** Verify correct CRS before publishing to web maps
* **C.** Adjust map colors
* **D.** Compare record counts before and after grouping
* **Correct Answers:** **A, B, D**

---

### **Question 8**

**Why do planners rely on grouped totals instead of raw spatial records?**

* **A.** Grouped totals align with decision-making and resource allocation
* **B.** Aggregation eliminates validation
* **C.** Grouped data stores faster
* **D.** Raw records are inaccurate
* **Correct Answer:** **A**

---

### **Question 9**

**Why do planners validate aggregated totals before using them for decision-making?**

* **A.** Grouped totals influence resource allocation and must reflect accurate territory-level data
* **B.** Aggregation automatically guarantees accuracy
* **C.** Validation improves map styling
* **D.** Aggregation replaces the need for joins
* **Correct Answer:** **A**

---

### **Question 10**

**A planning analyst is preparing a spatial dataset for publication after completing a city-to-county analysis. What is the most appropriate final check before publishing?**

* **A.** Remove all unused attributes without reviewing results
* **B.** Confirm the dataset is aligned for web mapping and reflects validated territory-level summaries
* **C.** Change the spatial predicate after aggregation
* **D.** Re-run the aggregation without checking joins
* **Correct Answer:** **B**

---

### **Quick Answer Key**

| Q# | Correct Option(s) |
| --- | --- |
| **Q1** | **B** |
| **Q2** | **A, B, C** |
| **Q3** | **A** |
| **Q4** | **D** |
| **Q5** | **A, B, C** |
| **Q6** | **A** |
| **Q7** | **A, B, D** |
| **Q8** | **A** |
| **Q9** | **A** |
| **Q10** | **B** |
