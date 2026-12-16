## Module 4

**Module 4: Accessing Databases using Python** (from *Databases and SQL for Data Science with Python*) bridges SQL databases with Python and Jupyter Notebook environments so analysts can automate database operations and analyze query outputs with Pandas.

### 1. Connecting to Databases via Python DB-API

* **Python DB-API Architecture:** Explores how Python interfaces with relational database management systems using standardized `connection` objects (managing database sessions and commits) and `cursor` objects (executing SQL statements and fetching rows).
* **Programmatic Table & Data Operations:** Demonstrates connecting to SQLite (and optionally IBM Db2 via `ibm_db`), creating tables, inserting records, and running parameterized queries directly from Python scripts.
* **Applied Practice:** Reinforced in **Hands-on Lab: Creating Tables, Inserting and Querying Data**.

### 2. Querying Databases with Jupyter SQL Magic

* **SQL Magic Commands:** Introduces the `ipython-sql` extension in Jupyter Notebooks, using line magic (`%sql`) for single-line statements and cell magic (`%%sql`) for multi-line SQL blocks.
* **Python Variable Integration:** Covers passing Python variables into SQL queries (`:variable`) and assigning SQL query results directly to Python objects, practiced in **Hands-on Tutorial: Accessing Databases with SQL Magic**.

### 3. Data Analysis with Python & Pandas

* **SQL-to-Pandas Workflows:** Demonstrates loading external CSV datasets into database tables and converting SQL query outputs into **Pandas DataFrames** for statistical summarization, data wrangling, and visualization.
* **Applied Practice & Assessment:** Culminates in **Hands-on Lab: Analyzing a Real-World Data Set** (with optional IBM Db2 equivalents), supported by a Python database access cheat sheet and a graded module quiz.
