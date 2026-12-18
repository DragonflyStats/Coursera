## Data Quality

### Module 3 (Part 1): Data Quality, Importing & Data Privacy — Detailed Summary

Before any meaningful analysis, aggregation, or visualization can take place in a spreadsheet, analysts must confirm that the underlying data is trustworthy, properly structured upon import, and handled in compliance with privacy standards. Part 1 of Module 3 lays this groundwork across three core areas:

#### 1. The Five Traits of Data Quality

High-quality data is essential for accurate decision-making—flawed inputs inevitably lead to misleading insights ("garbage in, garbage out"). To evaluate whether a dataset is fit for analysis, analysts check it against five core quality traits:

* **Accuracy:** Data values must correctly reflect the real-world facts, measurements, or events they represent (free from typos, calculation errors, or outdated figures).
* **Completeness:** All required records and fields should be present without critical missing values, blank rows, or truncated entries that could bias summary statistics.
* **Reliability:** Data must be consistent and trustworthy across different sources, systems, and time periods, meaning repeated measurements or extracts yield dependable results without contradiction.
* **Relevance:** The dataset should directly pertain to the business question or analytical objective at hand—including extraneous or unrelated variables adds noise and slows down analysis.
* **Timeliness:** Data must be sufficiently up-to-date for the context of the analysis; using stale records for fast-moving operational decisions reduces the validity of the findings.

#### 2. Importing External File Data into Excel

In real-world workflows, data rarely starts inside a formatted `.xlsx` workbook—it is commonly exported from databases, web applications, or legacy systems as plain text (`.txt`) or comma-separated values (`.csv`) files.

* **Using the Text Import Wizard:** Excel provides the **Text Import Wizard** to bring external text-based data cleanly into worksheets. Through this tool, you can:
* Specify whether the file is **delimited** (fields separated by a character such as a comma, tab, semicolon, or space) or **fixed width** (fields aligned in columns with spaces between them).
* Preview how rows will split across columns before completing the import.
* Assign appropriate **data types** (such as Text, Date, or General/Numeric) to individual columns to prevent common issues—for example, Excel stripping leading zeros from postal codes/IDs or misinterpreting dates.



#### 3. The Three Fundamentals of Data Privacy

Because analysts routinely work with customer, employee, financial, or healthcare records, responsible data handling is a core professional requirement. Data privacy rests on three fundamental pillars:

* **Confidentiality:** Protecting sensitive or personally identifiable information (PII) from unauthorized access, exposure, or accidental sharing (e.g., applying password protection, access controls, or anonymization/masking before sharing spreadsheets).
* **Collection and Use:** Ensuring data is gathered transparently with proper consent, and used strictly for the legitimate, stated purpose for which it was collected—minimizing unnecessary retention of sensitive fields.
* **Compliance:** Adhering to applicable legal, regulatory, and organizational standards governing data protection (such as GDPR, HIPAA, or internal company governance policies) throughout the data lifecycle.

---

### Corresponding Module 3 (Part 1) Lessons

* **Introduction to Data Quality** *(Video • 3 min)* — Explores why data quality matters and defines the five core traits.
* **Importing File Data** *(Video • 5 min)* — Demonstrates importing external text and CSV files into Excel using the Text Import Wizard.
* **Basics of Data Privacy** *(Video • 5 min)* — Covers confidentiality, collection/use, and compliance principles.
* **Viewpoints: Data Quality and Privacy** *(Video • 4 min)* — Shares practitioner perspectives on maintaining quality and privacy in real-world analytics.
* **Summary and Highlights** *(Reading • 10 min)* — Consolidates the key concepts above.
* **Assessments:** *Practice Quiz* (10 min) and *Graded Quiz* (**100%**).

*(Note: In earlier editions of this Coursera course, Module 3 was labeled "Week 3," which is why the reading heading still appears as `Week3: Data Quality Summary and Highlights`.)*
