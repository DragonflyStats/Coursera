Here is the corrected **Graded Quiz: Build a Data Warehouse** with **Question 4** updated to **A (`6`)**, along with the revised explainer, Answer Key Summary, and Compact Sequence.

---

### Question 1

**Which of these columns is not a valid column of the `softcartDimDate` table based on Task 1 of the previous Data Warehousing lab?**

* **A.** WeekNumber
* **B.** Product
* **C.** Quarter
* **D.** WeekDay

**Correct Answer:** **B** (`Product`)

**Explainer:** `WeekNumber`, `Quarter`, and `WeekDay` are date/time attributes, whereas `Product` is not a date dimension column and does not belong in `softcartDimDate`.

---

### Question 2

**How many columns are there in the `softcartDimCategory` table based on Task 2 of the previous Data Warehousing lab?**

* **A.** 2
* **B.** 1
* **C.** 4
* **D.** 3

**Correct Answer:** **A** (`2`)

**Explainer:** `softcartDimCategory` is a 2-column lookup dimension table containing `categoryid` and `category`.

---

### Question 3

**How many columns are there in the `softcartDimItem` table based on Task 3 of the previous Data Warehousing lab?**

* **A.** 3
* **B.** 4
* **C.** 1
* **D.** 2

**Correct Answer:** **D** (`2`)

**Explainer:** Like `softcartDimCategory`, `softcartDimItem` is a 2-column lookup dimension table containing `itemid` and `item`.

---

### Question 4 *(Corrected)*

**How many columns are there in the `softcartFactSales` table based on Task 5 of the previous Data Warehousing lab?**

* **A.** 6
* **B.** 4
* **C.** 5
* **D.** 3

**Correct Answer:** **A** (`6`)

**Explainer:** The `softcartFactSales` table contains **6** columns: `orderid`, `dateid`, `categoryid`, `itemid`, `countryid`, and `totalprice`.

---

### Question 5

**Which of these columns is not a valid column of the `softcartFactSales` table based on Task 5 of the previous Data Warehousing lab?**

* **A.** itemid
* **B.** Country
* **C.** dateid
* **D.** categoryid

**Correct Answer:** **B** (`Country`)

**Explainer:** In a star schema, the fact table stores foreign key IDs (such as `countryid`, `itemid`, `dateid`, `categoryid`), not descriptive text attributes like `Country`.

---

### Question 6

**Which of these `GROUP BY` clauses is the correct one used in the query based on Task 5 of the Data Warehouse Reporting lab?**

* **A.** `group by grouping columns`
* **B.** `groupby grouping sets`
* **C.** `group by grouping sets`
* **D.** `group by sets`

**Correct Answer:** **C** (`group by grouping sets`)

**Explainer:** Standard SQL syntax requires two separate words for `GROUP BY` followed by `GROUPING SETS` to compute subtotals across multiple grouping combinations.

---

### Question 7

**Which of these columns is included in the `ROLLUP` clause of the query based on Task 6 of the Data Warehouse Reporting lab?**

* **A.** `year, category`
* **B.** `year, country`
* **C.** `amount, country`
* **D.** `year, amount`

**Correct Answer:** **B** (`year, country`)

**Explainer:** Task 6 rolls up total sales hierarchically by year and country (`GROUP BY ROLLUP(d.year, c.country)`).

---

### Question 8

**Which of these `CUBE` clauses is the correct one to use in the query based on Task 7 of the Data Warehouse Reporting lab?**

* **A.** `group by cubegroup(year,country)`
* **B.** `group by cube[year,country]`
* **C.** `group by cubes(year,country)`
* **D.** `group by cube (year,country)`

**Correct Answer:** **D** (`group by cube (year,country)`)

**Explainer:** PostgreSQL uses the singular keyword `CUBE` with parentheses enclosing the column list: `GROUP BY CUBE (year, country)`.

---

### Question 9

**Which of these tables are joined to create the materialized view based on Task 8 of the Data Warehouse Reporting lab?**

* **A.** `FactSales, Dimcountry`
* **B.** `FactSales, DimDate`
* **C.** `FactSales, DimCategory`
* **D.** `DimDate, DimCategory`

**Correct Answer:** **A** (`FactSales, Dimcountry`)

**Explainer:** Task 8 creates `total_sales_per_country` by joining `"FactSales"` with `"DimCountry"` on `countryid` and summing `amount` grouped by `country`.

---

### Question 10

**Which of these columns is not a valid column of the `FactSales` table based on Task 4 of the Data Warehouse Reporting lab?**

* **A.** CountryId
* **B.** Country
* **C.** Amount
* **D.** Dateid

**Correct Answer:** **B** (`Country`)

**Explainer:** `"FactSales"` contains `orderid`, `dateid`, `countryid`, `categoryid`, and `amount`—the country name itself is stored in `"DimCountry"`.

---

### Answer Key Summary

| Q# | Correct Letter | Answer |
| --- | --- | --- |
| **Q1** | **B** | Product |
| **Q2** | **A** | 2 |
| **Q3** | **D** | 2 |
| **Q4** | **A** | 6 |
| **Q5** | **B** | Country |
| **Q6** | **C** | `group by grouping sets` |
| **Q7** | **B** | `year, country` |
| **Q8** | **D** | `group by cube (year,country)` |
| **Q9** | **A** | `FactSales, Dimcountry` |
| **Q10** | **B** | Country |

**Compact Sequence:** `1: B | 2: A | 3: D | 4: A | 5: B | 6: C | 7: B | 8: D | 9: A | 10: B`
