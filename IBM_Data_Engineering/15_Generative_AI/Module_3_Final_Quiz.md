
## **1. What is the recommended data storage solution for an online retail company that does not want to use cloud platforms?**

A. An on‑premises SQL database ✔️  
B. An external hard drive  
C. Cloud‑based storage  
D. A NoSQL database  

**Explanation:**  
- **A** is correct because it provides structured, reliable, multi-user access without cloud dependency.  
- **B** is not suitable for multi-user transactional systems.  
- **C** contradicts the requirement of *not* using cloud platforms.  
- **D** is possible but not the recommended default for transactional retail data.

**Your score:** 1 / 1

---

## **2. Which table contains the information about the available quantity of items?**

A. Customer table  
B. Inventory table ✔️  
C. None of the above  
D. Transaction Invoice table  

**Explanation:**  
- **B** is correct because inventory systems track stock levels.  
- **A** stores customer details.  
- **D** stores purchase events, not stock quantities.

**Your score:** 1 / 1

---

## **3. What data type is used for the `UnitPrice` column in the Inventory table?**

A. INT  
B. VARCHAR(20)  
C. DECIMAL(10, 2) ✔️  
D. DATE  

**Explanation:**  
- **C** is correct because prices require decimal precision.  
- **A** cannot store decimals.  
- **B** is not appropriate for numeric calculations.  
- **D** is unrelated.

**Your score:** 1 / 1

---

## **4. What infrastructure requirement is necessary for the Data Integration stage?**

A. Data visualization software  
B. Data connectors  
C. Data processing frameworks ✔️  
D. Business intelligence tools  

**Explanation:**  
- **C** is correct because integration requires processing engines (Spark, Hadoop, etc.).  
- **A** and **D** are used later in analytics.  
- **B** helps with ingestion but not integration.

**Your score:** 1 / 1

---

## **5. What is the correct method to read CSV data from a URL using Pandas?**

A. read_data(url)  
B. read_csv(url)  
C. pd.read_csv(url) ✔️  
D. import_csv(url)  

**Explanation:**  
- **C** is the correct Pandas syntax.  
- **A**, **B**, and **D** are not valid Pandas functions.

**Your score:** 1 / 1

---

## **6. Which condition is used to filter out entries based on the StockCode column?**

A. Remove entries where StockCode is missing  
B. Remove entries where StockCode is 'M'  
C. Remove entries where StockCode is 'F'  
D. Remove entries where StockCode starts with the character 'C' ✔️ (expected correct answer)

**Explanation:**  
- **D** is correct because StockCodes beginning with 'C' represent non‑product codes (e.g., charges).  
- **A**, **B**, and **C** do not match the ETL workflow requirement.

**Your score:** 0 / 1

---

## **7. What method is used to load the final data into an SQLite database as a table named `Purchase_transactions`?**

A. `load_data('Invoice_Records.db', 'Purchase_transactions')`  
B. `data.to_sql('Purchase_transactions', conn, if_exists='replace', index=False)` ✔️  
C. `to_sql('Invoice_Records.db', 'Purchase_transactions')`  
D. `save_to_sqlite('Invoice_Records.db', 'Purchase_transactions')`  

**Explanation:**  
- **B** is correct — this is the actual Pandas → SQLite write method.  
- **A**, **C**, and **D** are not valid Pandas functions.

**Your score:** 0 / 1

---

## **8. What SQL query extracts all records where Country = 'Germany'?**

A. `SELECT * FROM Purchase_transactions WHERE Country == 'Germany'`  
B. `SEARCH * FROM Purchase_transactions WHERE Country = 'Germany'`  
C. `SELECT * FROM Purchase_transactions WHERE Country = 'Germany'` ✔️  
D. `GET * FROM Purchase_transactions WHERE Country = 'Germany'`  

**Explanation:**  
- **C** is correct — standard SQL uses `=`.  
- **A** works in SQLite but is not standard SQL.  
- **B** and **D** use invalid SQL keywords.

**Your score:** 0 / 1

---

## **9. What is the purpose of grouping records by InvoiceNo and Description before Apriori?**

A. To calculate the total revenue for each invoice  
B. To extract association rules based on item quantities  
C. To identify unique items in each invoice ✔️  
D. To prepare the data for one‑hot encoding  

**Explanation:**  
- **C** is correct — Apriori requires a list of unique items per transaction.  
- **D** is a side effect, not the purpose.  
- **A** and **B** do not relate to Apriori preprocessing.

**Your score:** 0 / 1

---

## **10. What method applies one‑hot encoding before Apriori?**

A. `apply_encoding(lambda x: True if x > 0 else False)`  
B. `applymap(lambda x: True if x > 0 else False)` ✔️  
C. `encode_data(lambda x: True if x > 0 else False)`  
D. `transform_data(lambda x: True if x > 0 else False)`  

**Explanation:**  
- **B** is correct — `applymap` applies a function element‑wise across the DataFrame.  
- **A**, **C**, and **D** are not valid Pandas methods.

**Your score:** 0 / 1

---


### Question 1

What is the recommended data storage solution for an online retail company that does not want to use cloud platforms?

A. A NoSQL database

B. Cloud-based storage

C. An on-premises SQL database

D. An external hard drive

#### Explanation

* The recommended data storage solution for an online retail company that does not want to use cloud platforms is ***C. An on-premises SQL database***.
* This setup allows for reliable, structured data storage with robust querying capabilities while ensuring data stays within the company's own infrastructure.

--------------------------------------------

### Question 2

Which table in the proposed data schema for the online retail store contains the information about the available quantity of items?

A. Inventory table
B. Customer table
C. None of the above
D. Transaction Invoice table

#### Explanation

* The correct answer is ***A. Inventory table***. 
* The Inventory table typically contains information about the available quantity of items, along with other relevant details like item descriptions, SKU numbers, and stock levels.

--------------------------------------------

### Question 3

In the proposed data schema for the online retail store, which data type is used for the "UnitPrice" column in the Inventory table?

A. <tt>DECIMAL(10, 2)</tt>

B. <tt>VARCHAR(20)</tt>

C. <tt>DAT</tt>

D. <tt>INT</tt>

#### Explanation

* The Unit price is a floating value with 2 significant decimal places.

-------------------------------------------------------------------------------------------------------------

### Question 4

What infrastructure requirement is necessary for the Data Integration stage of the data workflow based on the proposed data architecture?


A. Data visualization software

B. Data connectors

C. Data processing frameworks

D. Business intelligence tools

#### Explanation 

Data processing frameworks are essential for the data integration stage of the data workflow.

-------------------------------------------------------------------------------------------------------------

### Question 5

What is the correct method to read CSV data from a URL in Python using Pandas for the transactional data table, assuming that pandas are imported in the code as ‘pd’?

A. ***Correct*** <tt>pd.read_csv(url)</tt>

B. <tt>read_data(url)</tt>

C. <tt>read_csv(url)</tt>

D. <tt>import_csv(url)</tt>

#### Explanation

This is the appropriate method of reading a CSV file available at a URL.

-------------------------------------------------------------------------------------------------------------

### Question 6

Which condition is used to filter out entries in the transactional data table based on the StockCode column in Python?


A. ***Incorrect***  Remove entries where StockCode is 'M'

B. Remove entries where StockCode is 'F'

C. ***Incorrect*** Remove entries where StockCode starts with the character 'C'

D. ***Incorrect*** Remove entries where StockCode is missing


Incorrect
Incorrect. Please refer to The ETL workflow section prompt response in the final project lab.

-------------------------------------------------------------------------------------------------------------

### Question 7

What method is used to load the final data into an SQLite database as a table named '<tt>Purchase_transactions</tt>' in Python?


A. <tt>to_sql('Invoice_Records.db', 'Purchase_transactions')</tt>

B. <tt>data.to_sql('Purchase_transactions', conn, if_exists='replace', index=False)</tt>

C. <tt>load_data('Invoice_Records.db', 'Purchase_transactions')</tt>

D. <tt>save_to_sqlite('Invoice_Records.db', 'Purchase_transactions')</tt>


Correct
Correct! This is the appropriate format to load data to an SQL database table.

* It's actually B. <tt>data.to_sql('Purchase_transactions', conn, if_exists='replace', index=False). </tt>
* This method from the pandas library allows you to write records stored in a DataFrame to a SQL database. 

----------------------------------------------------------------------

### Question 8

What SQL query is used to extract all records from the 'Purchase_transactions' table in the 'Invoice_Records' database where the Country parameter is set to Germany?


A. <tt>SELECT * FROM Purchase_transactions WHERE Country = 'Germany'</tt>

B. <tt>GET * FROM Purchase_transactions WHERE Country = 'Germany'</tt>

C. ***Incorrect*** <tt>SEARCH * FROM Purchase_transactions WHERE Country = 'Germany'</tt>

D. ***Incorrect***  <tt>SELECT * FROM Purchase_transactions WHERE Country == 'Germany'</tt>



-------------------------------------------------------------------------------

### Question 9

What is the purpose of grouping records by InvoiceNo and Description with total quantities before applying the Apriori algorithm in Python?


A. ***CORRECT*** To identify unique items in each invoice

B. To extract association rules based on item quantities

C. To prepare the data for one-hot encoding

D. To calculate the total revenue for each invoice


Correct
Correct! Grouping the information based on InvoiceNo and Description will identify unique items in each unique invoice number.

-------------------------------------------------------------------------------

### Question 10

What method is used to apply one-hot encoding on the grouped data table before performing the Apriori algorithm in Python?


A. <tt>applymap(lambda x: True if x > 0 else False)</tt>

B. <tt>encode_data(lambda x: True if x > 0 else False)</tt>

C. <tt>apply_encoding(lambda x: True if x > 0 else False)</tt>

D. <tt>transform_data(lambda x: True if x > 0 else False)</tt>

#### Explanation

The correct method to apply one-hot encoding on the grouped data table before performing the Apriori algorithm in Python is A. applymap(lambda x: True if x > 0 else False). 

This method helps in transforming the data to a format suitable for the Apriori algorithm.
