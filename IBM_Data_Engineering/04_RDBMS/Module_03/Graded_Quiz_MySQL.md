# Graded Quiz: MySQL

This assessment evaluates foundational skills in administering and using MySQL, including navigating MySQL Workbench, configuring database encoding in phpMyAdmin, populating tables with small datasets, distinguishing foreign keys from primary keys, and identifying web-based MySQL administration tools.

## Summary of Answers

* **Question 1:** **C** — `Schemas` *(Note: Your submission answered `Object Browser`, which was marked incorrect.)*
* **Question 2:** **C** — When you name the new database *(Correct)*
* **Question 3:** **A & B** — Entering the rows using the phpMyAdmin interface manually; Running SQL `INSERT` statements to enter the rows *(Correct)*
* **Question 4:** **B** — Must relate to a unique primary key *(Correct)*
* **Question 5:** **A** — `phpMyAdmin` *(Correct)*

---

### Question 1

*In MySQL Workbench, the **Schemas** tab (located in the Navigator pane alongside **Administration**) is used to browse and inspect database objects such as tables, views, stored procedures, and functions.*

**In MySQL Workbench, which UI page do you utilize to inspect the objects in your database?**

* **A.** Object Browser *(Your answer — Incorrect)*
* **B.** Visual Data Editor
* **C.** **Schemas** *(Correct)*
* **D.** Administration

---

### Question 2

*When creating a new database on the **Databases** tab in phpMyAdmin, you assign both the database name and the character encoding/collation at the same step.*

**When setting up a MySQL database using phpMyAdmin, at what stage do you choose the encoding method for the data?**

* **A.** When you add tables to the database
* **B.** When you define the columns in the table
* **C.** **When you name the new database** *(Correct)*
* **D.** When you see a summary of the new table’s structure.

---

### Question 3

*For small datasets, manually entering rows via the phpMyAdmin GUI or executing individual SQL `INSERT` statements are the most direct approaches; importing data files or restoring backups are suited for bulk data.*

**Which of the following approaches help fill MySQL database tables with small amounts of data? [Select two]**

* **A.** **Entering the rows using the phpMyAdmin interface manually** *(Correct)*
* **B.** **Running SQL `INSERT` statements to enter the rows** *(Correct)*
* **C.** Insert the rows from a data file
* **D.** Restore the rows from a backup

---

### Question 4

*Unlike primary keys—which must be unique and non-null within their own table—foreign keys can contain duplicate values or nulls, provided any non-null value references a unique primary key in the parent table.*

**When contrasting foreign keys with primary keys, which statement exclusively pertains to foreign keys?**

* **A.** Are unique within the table
* **B.** **Must relate to a unique primary key** *(Correct)*
* **C.** Cannot contain nulls
* **D.** Are always indexed

---

### Question 5

*`phpMyAdmin` is a widely adopted, third-party open-source tool designed specifically to administer MySQL through a web browser interface, whereas MySQL Workbench is a desktop application and `mysqladmin` is a command-line utility.*

**Which of the following tools administers MySQL from a graphical web interface?**

* **A.** **`phpMyAdmin`** *(Correct)*
* **B.** `MySQL Workbench`
* **C.** `MySQL`
* **D.** `mysqladmin`
