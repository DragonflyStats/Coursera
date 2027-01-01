Here are the answers and brief explainers for the **Module 1 Practice Quiz: Data Flow Fundamentals Knowledge Check**.

### Question 1

**A data engineer is creating a data flow diagram for an e-commerce system. Which symbol should be used to represent the customer database that stores processed order information?**

* **Correct Answer:** **Rectangle (Data Store symbol)**
* **Explainer:** In standard DFD notation, a rectangle (or open-ended rectangle) represents a **data store** where processed information is persisted, such as a database or data warehouse. Circles represent processes, diamonds represent decision points, and double-bordered squares represent external entities.

---

### Question 2

**When mapping data transformations in a complex pipeline, which elements should be documented for each processing step? (Select all that apply)**

* **Correct Answers:**
* **Input data format and volume specifications**
* **Business rules and transformation logic applied**
* **Error handling and exception processing procedures**


* **Explainer:** Operational transformation documentation captures what goes in (format and volume), how it changes (business rules and logic), and what happens when something fails (error handling). Personal information about the developer is not part of pipeline documentation.

---

### Question 3

**What term describes the starting points in a data flow diagram where information originates, such as databases, APIs, or streaming systems?**

* **Correct Answer:** `data sources`
* **Explainer:** **Data sources** is the standard term for upstream origins that feed data into a pipeline (formatted in lowercase per the instructions, with no punctuation).

---

### Question 4

**An e-commerce website generates 2,000 clickstream events per minute during peak hours. If each event contains 500 bytes of data, how many megabytes of data flow through the system per hour during peak traffic?**

* **Step-by-step calculation:**
* Events per hour: $2,000 \times 60 = 120,000\text{ events/hour}$
* Bytes per hour: $120,000 \times 500\text{ bytes} = 60,000,000\text{ bytes/hour}$
* Convert to MB (decimal, $1\text{ MB} = 1,000,000\text{ bytes}$): $60,000,000 \div 1,000,000 = \mathbf{60}$


* **Correct Answer:** `60`

---

### Question 5

**What is the most critical documentation requirement for the real-time processing component?**

* **Correct Answer:** **Transformation logic, data quality rules, and segmentation algorithms applied during processing**
* **Explainer:** The core purpose of documenting a processing/transformation stage is explaining *how* the data is altered, validated, and segmented so teams can understand, audit, and maintain the logic.

---

### Answer Key Summary

| Q# | Correct Answer(s) |
| --- | --- |
| **1** | Rectangle (Data Store symbol) |
| **2** | Input data format and volume specifications; Business rules and transformation logic applied; Error handling and exception processing procedures |
| **3** | `data sources` |
| **4** | `60` |
| **5** | Transformation logic, data quality rules, and segmentation algorithms applied during processing |
