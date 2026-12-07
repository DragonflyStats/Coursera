Here are the correct answers, option orderings, and brief explanations for all 10 Plotly and Dash questions:

---

### **Question 1**

**Fill in the blank. Web-based visualizations created using _____ Python can be displayed in Jupyter Notebook, saved to standalone HTML files, or served as part of pure Python-built web applications using Dash.**

* **Options:**
* **A** *(1st)* — Figma
* **B** *(2nd)* — Plotly
* **C** *(3rd)* — Dash
* **D** *(4th)* — Matplotlib


* **Correct Answer:** **B *(2nd option)* — Plotly**
* **Explanation:** **Plotly** Python (`plotly.py`) generates interactive, browser-rendered visualizations that embed inside Jupyter Notebooks, export to standalone `.html` files, or serve inside Dash web applications.

---

### **Question 2**

**Fill in the blank. The ____ graph objects module provides an automatically generated hierarchy of classes.**

* **Options:**
* **A** *(1st)* — Plotly
* **B** *(2nd)* — Line
* **C** *(3rd)* — Bar
* **D** *(4th)* — Plot


* **Correct Answer:** **A *(1st option)* — Plotly**
* **Explanation:** The `plotly.graph_objects` module provides an automatically generated hierarchy of Python classes representing figures, traces, and layout components.

---

### **Question 3**

**In which dictionary-like format can a Plotly figure be represented?**

* **Options:**
* **A** *(1st)* — Plotly
* **B** *(2nd)* — Graph
* **C** *(3rd)* — Figure
* **D** *(4th)* — JSON


* **Correct Answer:** **D *(4th option)* — JSON**
* **Explanation:** Every Plotly figure is serialized under the hood as a nested dictionary structure conforming to the **JSON** schema (`data` and `layout` keys) for rendering by Plotly.js.

---

### **Question 4**

**True or False. Real-time visuals on the dashboard simplify the comprehension of various aspects of the business.**

* **Options:**
* **A** *(1st)* — True
* **B** *(2nd)* — False


* **Correct Answer:** **A *(1st option)* — True**
* **Explanation:** Real-time dashboard visuals consolidate live operational metrics into clear graphical views, enabling faster comprehension and decision-making across business units.

---

### **Question 5**

**_______ is a comprehensive library for creating static, animated, and interactive visualizations in Python.**

* **Options:**
* **A** *(1st)* — Matplotlib
* **B** *(2nd)* — JSON
* **C** *(3rd)* — Dash
* **D** *(4th)* — Plotly


* **Correct Answer:** **A *(1st option)* — Matplotlib**
* **Explanation:** Matplotlib's official library description defines it as *"a comprehensive library for creating static, animated, and interactive visualizations in Python."*

---

### **Question 6**

**Data can be presented by using different types of what?**

* **Options:**
* **A** *(1st)* — Dashboards
* **B** *(2nd)* — Matplotlib
* **C** *(3rd)* — Visuals
* **D** *(4th)* — Plots


* **Correct Answer:** **D *(4th option)* — Plots** *(or **C — Visuals**; in the IBM Data Visualization with Python course text, the exact sentence reads: "Data can be presented by using different types of **plots**.")*
* **Explanation:** Different types of **plots** (such as bar, line, scatter, pie, and box plots) are chosen based on the structure of the data and the analytical question being answered.

---

### **Question 7**

**True or False. Plotly Express is a high-level wrapper for Plotly.**

* **Options:**
* **A** *(1st)* — False
* **B** *(2nd)* — True


* **Correct Answer:** **B *(2nd option)* — True**
* **Explanation:** `plotly.express` is a high-level wrapper around `plotly.graph_objects` that enables creating full figures in a single concise function call.

---

### **Question 8**

**A callback function is a ________.**

* **Options:**
* **A** *(1st)* — An extension
* **B** *(2nd)* — Decorator
* **C** *(3rd)* — A line of Code
* **D** *(4th)* — A file


* **Correct Answer:** **B *(2nd option)* — Decorator**
* **Explanation:** In Dash, interactivity is defined by wrapping a Python function with the `@app.callback` **decorator**, which links input component properties to output component properties.

---

### **Question 9**

**Dash is an Open-Source User Interface Python library for creating reactive, _________.**

* **Options:**
* **A** *(1st)* — Data
* **B** *(2nd)* — Code
* **C** *(3rd)* — Web-based applications
* **D** *(4th)* — Graphs


* **Correct Answer:** **C *(3rd option)* — Web-based applications**
* **Explanation:** Dash is an open-source Python framework for building reactive, **web-based applications** (such as analytical dashboards) without requiring JavaScript.

---

### **Question 10**

**Which two parameters are needed to decorate a callback function? Select two.**

* **Options:**
* **A** *(1st)* — Dash core
* **B** *(2nd)* — Dash
* **C** *(3rd)* — Input
* **D** *(4th)* — Output


* **Correct Answers:** **C & D *(3rd and 4th options)***
* **Input**
* **Output**


* **Explanation:** The `@app.callback(Output(...), Input(...))` decorator requires `Output` and `Input` objects specifying the `component_id` and `component_property` that trigger and receive updates.



---

### **Quick Answer Key**

| Question | Option Letter & Position | Correct Answer(s) |
| --- | --- | --- |
| **Q1** | **B** *(2nd)* | **Plotly** |
| **Q2** | **A** *(1st)* | **Plotly** |
| **Q3** | **D** *(4th)* | **JSON** |
| **Q4** | **A** *(1st)* | **True** |
| **Q5** | **A** *(1st)* | **Matplotlib** |
| **Q6** | **D** *(4th)* | **Plots** |
| **Q7** | **B** *(2nd)* | **True** |
| **Q8** | **B** *(2nd)* | **Decorator** |
| **Q9** | **C** *(3rd)* | **Web-based applications** |
| **Q10** | **C, D** *(3rd, 4th)* | **Input** <br>

<br> **Output** |

**Compact Sequence:** `1: B | 2: A | 3: D | 4: A | 5: A | 6: D | 7: B | 8: B | 9: C | 10: C, D`
