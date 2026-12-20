## Module 4: Working with Data in Python 

**Module 4: Working with Data in Python** bridges core Python programming with real-world data engineering and analysis. It shifts the focus from writing standalone scripts to reading, cleaning, transforming, and saving external datasets using both Python's built-in file-handling capabilities and the two foundational libraries of the data science ecosystem: **Pandas** and **NumPy**.

---

### 1. Reading and Writing Files with `open`

The module begins with Python's native approach to file input/output (I/O), teaching how to interact directly with external files in formats such as text, CSV, and JSON:

* **Reading Files (`open`):** Opening files safely (using context managers like `with open(...)`), reading entire contents or line-by-line, and understanding file modes (`"r"` for read) and cursor positions.
* **Writing & Appending Files:** Creating new files, writing data out (`"w"`), or appending new entries to existing files (`"a"`)—a foundational skill for tasks like generating audit logs (e.g., `code_log.txt`) or saving raw text outputs.



This section pairs short instructional videos (*Reading Files with Open*, 3 min; *Writing Files with Open*, 2 min) with readings (10 min and 7 min), two 30-minute hands-on labs, and an 8-minute practice quiz.

---

### 2. Data Analysis and Manipulation with Pandas

Next, the module introduces **Pandas**, the industry-standard Python library for working with structured, tabular data (rows and columns) via **DataFrames** and **Series**:

* **Loading Data:** Importing data from structured sources such as CSV and JSON files into DataFrames (e.g., `pd.read_csv()` and `pd.read_json()`).


* **Selecting & Manipulating Data:** Accessing specific columns, slicing rows, filtering records, and creating or modifying columns—essential for cleaning raw datasets and performing column-level transformations.
* **Working with and Saving Data:** Exporting processed DataFrames back to external storage such as CSV files (using `df.to_csv(..., index=False)`) or databases.



This section includes two videos (*Pandas: Loading Data*, 4 min; *Pandas: Working with and Saving Data*, 2 min), a 10-minute reading, a *Practice Lab: Selecting Data in a DataFrame* (30 min), a *Hands on Lab: Loading Data with Pandas* (30 min), and a 10-minute practice quiz.

---

### 3. Numerical Computing with NumPy

To support fast, vectorized mathematical operations and array manipulation, the final core technical section covers **NumPy**:

* **One-Dimensional NumPy:** Creating and indexing 1D arrays (`ndarray`), performing element-wise arithmetic, applying mathematical functions (such as rounding with `np.round()`), and understanding the performance advantages over standard Python lists.


* **Two-Dimensional NumPy & Matrix Mathematics:** Working with 2D arrays (matrices), inspecting shapes and dimensions, slicing rows and columns, and performing matrix addition, multiplication, and dot products.

This section features an 11-minute video and 40-minute lab on 1D NumPy, a 5-minute *Matrix Mathematics* reading, a 7-minute video and 30-minute lab on 2D NumPy, a 10-minute *Beginner's Guide to NumPy* reading, and a 6-minute practice quiz.

---

### 4. Module Structure & Key Resources

Module 4 balances foundational theory with intensive lab practice across file handling, Pandas, and NumPy:

* **Videos:** *Reading Files with Open* (3 min), *Writing Files with Open* (2 min), *Pandas: Loading Data* (4 min), *Pandas: Working with and Saving Data* (2 min), *One Dimensional Numpy* (11 min), and *Two Dimensional Numpy* (7 min).
* **Hands-On & Practice Labs:** *Reading Files with Open* (30 min), *Writing Files with Open* (30 min), *Selecting Data in a DataFrame* (30 min), *Loading Data with Pandas* (30 min), *One Dimensional Numpy* (40 min), and *Two Dimensional Numpy* (30 min).
* **Reference Materials:** *Module 4 Summary* (5 min), *Cheat Sheet: Working with Data in Python* (10 min), and *Module 4 Glossary* (10 min).
* **Assessments:** Unscored practice quizzes for File I/O, Pandas, and NumPy, culminating in the **Module 4 Graded Quiz: Working with Data in Python** (which you completed with a grade of **100%**).
