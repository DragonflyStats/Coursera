Here is the **complete, finalized 35/35 answer list** for all 18 questions of the **IBM Data Warehousing Capstone Project**, updated with every rubric fix from your graded feedback (including the `#!/bin/bash` shebang for **Question 3**).

---

### Module 1: OLTP Database (`sales` / `sales_data`)

**1. SQL statement to create `sales_data` in the `sales` database (3 points)**

```sql
CREATE DATABASE sales;
USE sales;

CREATE TABLE sales_data (
    product_id INT,
    customer_id INT,
    price DECIMAL,
    quantity INT,
    timestamp TIMESTAMP
);

```

**2. SQL query to find the count of records in `sales_data` (2 points)**

```sql
SELECT COUNT(*) FROM sales_data;

```

**3. Bash command in `datadump.sh` to export `sales_data` to `sales_data.sql` (3 points)** — *Updated with shebang*

```bash
#!/bin/bash
mysqldump -u root -p<your_password> sales sales_data > sales_data.sql

```

---

### Module 2: Data Warehouse Design & Reporting

**4. Fields identified for `softcartDimDate` dimension table (2 points)**
`dateid`, `date`, `Year`, `Quarter`, `QuarterName`, `Month`, `Monthname`, `Day`, `Weekday`, `WeekdayName`

**5. Field names identified in the remaining dimension tables (3 points)**

* **`softcartDimCategory`:** `categoryid`, `category`
* **`softcartDimItem`:** `itemid`, `item`
* **`softcartDimCountry`:** `countryid`, `country`

**6. Number of direct connections `softcartFactSales` has with other tables (1 point)**
**4** *(connects directly to `softcartDimDate`, `softcartDimCategory`, `softcartDimItem`, and `softcartDimCountry`)*

**7. SQL command for a `GROUPING SETS` query (`country`, `category`, `total_sales`) (2 points)**

```sql
SELECT
    co.country,
    ca.category,
    SUM(f.amount) AS total_sales
FROM "FactSales" f
LEFT JOIN "DimCountry" co
    ON f.countryid = co.countryid
LEFT JOIN "DimCategory" ca
    ON f.categoryid = ca.categoryid
GROUP BY GROUPING SETS (co.country, ca.category);

```

**8. SQL command for a `CUBE` query (`year`, `country`, `average_sales`) (2 points)**

```sql
SELECT
    d.year,
    co.country,
    AVG(f.amount) AS average_sales
FROM "FactSales" f
LEFT JOIN "DimDate" d
    ON f.dateid = d.dateid
LEFT JOIN "DimCountry" co
    ON f.countryid = co.countryid
GROUP BY CUBE (d.year, co.country);

```

**9. SQL command to create a materialized view named `total_sales_per_country` (2 points)** — *Updated to `CREATE MATERIALIZED VIEW`*

```sql
CREATE MATERIALIZED VIEW total_sales_per_country AS
SELECT
    co.country,
    SUM(f.amount) AS total_sales
FROM "FactSales" f
LEFT JOIN "DimCountry" co
    ON f.countryid = co.countryid
GROUP BY co.country;

```

---

### Module 3: Dashboard Creation (Screenshots & Analysis)

**10. Upload PNG: Month-wise total sales for 2020 (Task 4) (2 points)**

* Upload your clear PNG screenshot from **Task 4** of the Dashboard Creation lab.



**11. Upload PNG: Category-wise total sales (Task 5) (2 points)**

* Upload your clear PNG screenshot from **Task 5** of the Dashboard Creation lab.



**12. Upload PNG: Quarterly sales of mobile phones (Task 6) (1 point)**

* Upload your clear PNG screenshot from **Task 6** of the Dashboard Creation lab.



**13. Pair of consecutive months with the highest increase in sales (1 point)** — *Confirmed*

* **May and June**



**14. Category with the second-highest sales (1 point)** — *Confirmed*

* **Laptop**



---

### Module 4: ETL with MySQL, PostgreSQL, and Bash

**15. Command to extract from MySQL and load into PostgreSQL Staging warehouse (2 points)** — *Updated with shebang & 4-hour window*

```bash
#!/bin/bash

# Extract records from the last 4 hours from MySQL into a CSV file
mysql -u root -p<mysql_password> -h <mysql_host> -P <mysql_port> \
  -e "SELECT * FROM sales.sales_data WHERE timestamp >= DATE_SUB(NOW(), INTERVAL 4 HOUR);" \
  --batch --raw | sed 's/\t/,/g' > /home/project/sales_data.csv

# Load the CSV file into the PostgreSQL staging warehouse
export PGPASSWORD=<pg_password>
psql --username=postgres --host=localhost --dbname=sales_new \
  -c "\COPY sales_data FROM '/home/project/sales_data.csv' WITH DELIMITER ',' CSV HEADER;"

```

**16. Command to transform data and load it into `DimDate` (2 points)** — *Updated with shebang & `timestamp` column*

```bash
#!/bin/bash

# Transform data from sales_data using the timestamp column and load into DimDate
export PGPASSWORD=<pg_password>
psql --username=postgres --host=localhost --dbname=sales_new -c "INSERT INTO DimDate(dateid, date, Year, Quarter, QuarterName, Month, Monthname, Day, Weekday, WeekdayName) SELECT DISTINCT dateid, timestamp::date, EXTRACT(YEAR FROM timestamp), EXTRACT(QUARTER FROM timestamp), CONCAT('Q', EXTRACT(QUARTER FROM timestamp)), EXTRACT(MONTH FROM timestamp), TO_CHAR(timestamp, 'Month'), EXTRACT(DAY FROM timestamp), EXTRACT(DOW FROM timestamp), TO_CHAR(timestamp, 'Day') FROM sales_data;"

```

**17. Command to transform data and load it into `FactSales` (2 points)** — *Updated with shebang & `price * quantity`*

```bash
#!/bin/bash

# Transform data from sales_data (calculating total_sales) and load into FactSales
export PGPASSWORD=<pg_password>
psql --username=postgres --host=localhost --dbname=sales_new -c "INSERT INTO FactSales(orderid, dateid, countryid, categoryid, total_sales) SELECT orderid, dateid, countryid, categoryid, price * quantity AS total_sales FROM sales_data;"

```

**18. Command to schedule `ETL.sh` every 24 hours in `crontab` (2 points)** — *Updated with `crontab -e`*

```bash
crontab -e
0 0 * * * /home/project/ETL.sh

```
