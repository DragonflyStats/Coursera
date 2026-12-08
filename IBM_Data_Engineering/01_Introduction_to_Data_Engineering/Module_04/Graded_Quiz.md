# **Summary of the Exercise**

This exercise assessed your understanding of how Python, Jupyter Notebook, SQL extensions, and pandas interact when working with SQLite databases. The questions covered five core skills:

### **1. Connecting Jupyter Notebook to SQLite**
You identified the correct syntax for establishing a connection using the `%sql` magic command, reinforcing how Jupyter integrates with SQL extensions.

### **2. Understanding Cell Magic Commands**
You reviewed the purpose of cell magic in Jupyter Notebooks, including running non‑Python languages and timing cell execution. This helped distinguish true magic commands from unrelated tasks like loading databases.

### **3. Importing CSV Data into SQLite**
You analyzed Python code that reads a CSV file with pandas and writes it into an SQLite database. This demonstrated how pandas bridges file-based data and SQL storage.

### **4. Querying Databases in Python**
You evaluated multiple valid ways to execute SQL queries using both `pandas.read_sql()` and cursor-based execution. This reinforced practical querying patterns used in data workflows.

### **5. Performing Statistical Analysis with pandas**
You confirmed that `df.describe()` is the correct method for generating statistical summaries of a DataFrame.

---

### **Overall**
The exercise tested practical, hands‑on data engineering skills: connecting tools, loading data, querying databases, and analyzing results. Your score of **90%** shows strong proficiency and a solid grasp of the essential concepts.

--

## **Question 1**  
**Which of the following statements establishes the connection between a Jupyter Notebook SQL extension and an SQLite database `EMP.db`?**

**Options:**  
A. `%sql sqlite:///EMP.db`  
B.  
```
%sql

sqlite:///EMP.db
```  
C. `%sql sqlite:/EMP.db`  
D. `%sql sqlite3://EMP.db`

**Correct Answer:** **A**

---

## **Question 2**  
**Which two of the following are valid uses of cell magic in Jupyter Notebooks?**

**Options:**  
A. Coding in a programming language other than Python  
B. Converting the notebook’s default programming language  
C. Timing a complete cell block  
D. Loading an SQL database into a Jupyter Notebook  

**Correct Answers:** **A and C**  
**Feedback:**  
- Partially correct — more than one option was valid.  
- Option D should *not* be selected.

---


## **Question 3**  
**What is the outcome of the following Python code?**

```python
import sqlite3
import pandas as pd

conn = sqlite3.connect('HR.db')
data = pd.read_csv('./employees.csv')
data.to_sql('Employees', conn)
```

**Options:**  
A. The CSV file is read and converted into an SQL table `Employees` under the HR database  
B. The CSV file is converted to an SQL file  
C. The code throws a syntax error  
D. The CSV file is saved directly to `HR.db`

**Correct Answer:** **A**  
**Feedback:** Correct. Data from the CSV file is saved to an SQL table.

---

## **Question 4**  
**What is the correct way to query a database table using Python? (Choose two.)**

**Options:**  
A. `out = pandas.read_sql(query_statement, connection_object)`  
B. `out = dataframe.read_sql(query_statement, connection_object)`  
C.  
```python
cursor = connection.execute(query_statement)
out = cursor.fetchall()
```  
D. `out = connection.execute(query_statement)`

**Correct Answers:** **A and C**  
**Feedback:**  
 
- Options A and C are the correct approaches.

---

## **Question 5**  
**Which statement performs a statistical analysis of data in a pandas DataFrame `df`?**

**Options:**  
A. `df.describe()`  
B. `df.head()`  
C. `df.tail()`  
D. `df.info()`

**Correct Answer:** **A**  
**Feedback:** Correct. `df.describe()` provides statistical summaries of the DataFrame.

---

