## Graded Quiz 1
---

### Question 1

**What will be the output of this query if the `is_admin` column contains `true`, `false`, and `null` values?**

```sql
SELECT
  COALESCE(is_admin, false)
FROM users;

```

* **a.** All values will be set to `true`.
* **b.** All `false` values will be replaced with `null`.
* **c.** All values will be set to `false`.
* **d.** Null values will be replaced with `false`.

**Correct Answer:** **d** — Null values will be replaced with `false`.

**Explainer:** `COALESCE(is_admin, false)` evaluates each row's `is_admin` value from left to right and returns the first non-null value. Existing `true` and `false` values remain unchanged, while only `NULL` values fall back to `false`.

---

### Question 2

**Which SQL clause helps facilitate pivot-table-style aggregations?**

* **a.** `LEFT JOIN`
* **b.** `IFF`
* **c.** `UNION`
* **d.** `GROUP BY`

**Correct Answer:** **d** — `GROUP BY`

**Explainer:** `GROUP BY` collapses rows into summary buckets by category or dimension. When combined with conditional aggregation (such as `SUM(CASE WHEN ... THEN ... ELSE 0 END)`), it lets you reshape row-level data into pivot-table-style columns.

---

### Question 3

**In the date spine example, you want to go from this incomplete result:**

```text
date       | count
2025-01-04 | 1
2025-01-06 | 3

```

**to this complete result:**

```text
date       | count
2025-01-01 | 0
2025-01-02 | 0
2025-01-03 | 0
2025-01-04 | 1
2025-01-05 | 0
2025-01-06 | 3
2025-01-07 | 0

```

**But this query returns nulls for dates with no matching data:**

```sql
SELECT
  dates.date,
  sample_data.count
FROM dates
LEFT JOIN sample_data
  ON sample_data.date = dates.date

```

**What is missing? (Select all that apply.)**

* **a.** `WHERE dates.date >= '2025-01-01' AND dates.date <= '2025-01-07'`
* **b.** `COALESCE(sample_data.count, 0)`
* **c.** `RIGHT JOIN sample_data`
* **d.** `INNER JOIN sample_data`
* **e.** `AND sample_data.count IS NOT NULL`

**Correct Answers:** **a, b**

**Explainer:** Adding `WHERE dates.date >= '2025-01-01' AND dates.date <= '2025-01-07'` restricts the date spine table to the exact 7-day range you want to display. Wrapping `sample_data.count` in `COALESCE(sample_data.count, 0)` converts the `NULL` values produced by unmatched `LEFT JOIN` rows into `0`s.

---

### Question 4

**What is one scenario where you might need to use a subquery in SQL?**

* **a.** When you want to format the output of your query.
* **b.** When you want to combine rows from multiple tables.
* **c.** When you need to write a query without aliases.
* **d.** When a column’s value must be compared to an aggregate value.

**Correct Answer:** **d** — When a column’s value must be compared to an aggregate value.

**Explainer:** SQL does not allow aggregate functions like `AVG()` or `MAX()` directly inside a `WHERE` clause (e.g., `WHERE price > AVG(price)` throws an error). A subquery computes the aggregate first so the outer query can compare each row's column value against it.

---

### Question 5

**In standard SQL querying, what makes SQL different from many other programming languages when creating loop-like behavior?**

* **a.** SQL always uses explicit loop constructs like `for` and `while` to handle repetitive tasks.
* **b.** SQL uses cross joins as a direct replacement for every loop in other programming languages.
* **c.** SQL allows you to write custom loop functions that can be reused across different queries.
* **d.** SQL usually handles repetitive tasks by operating on sets of data rather than by writing traditional loops.

**Correct Answer:** **d** — SQL usually handles repetitive tasks by operating on sets of data rather than by writing traditional loops.

**Explainer:** SQL is a declarative, set-based language designed to apply transformations, joins, and aggregations across entire sets of rows simultaneously rather than iterating row by row with procedural `for` or `while` loops.

---

### Question 6

**Which query would help you determine the date range for `created_timestamp` in the `users` table?**

* **a.**
```sql
SELECT date, COUNT(*) AS row_count
FROM users
GROUP BY date

```


* **b.**
```sql
SELECT MIN(DATE(created_timestamp)) AS min_date, COUNT(*) AS row_count
FROM users

```


* **c.**
```sql
SELECT MIN(created_timestamp) AS min_date, MAX(created_timestamp) AS max_date
FROM users

```


* **d.**
```sql
SELECT locale, COUNT(*) AS user_count
FROM users
GROUP BY locale

```



**Correct Answer:** **c** — `SELECT MIN(created_timestamp) AS min_date, MAX(created_timestamp) AS max_date FROM users`

**Explainer:** To find the full date range of a timestamp column, you need both its earliest value (`MIN`) and its latest value (`MAX`).

---

### Question 7

**What does the `COALESCE` function do?**

* **a.** It removes all rows with null values from the dataset.
* **b.** It changes all values to `true`.
* **c.** It replaces null values with a specified fallback value.
* **d.** It combines multiple columns into one text column.

**Correct Answer:** **c** — It replaces null values with a specified fallback value.

**Explainer:** `COALESCE(expr1, expr2, ...)` returns the first non-null expression in its argument list, making it the standard SQL tool for substituting fallback values when data is `NULL`.

---

### Question 8

**Which are benefits of having access to a backbone table? (Select all that apply.)**

* **a.** It provides an additional layer of database security.
* **b.** It can facilitate complex transformations.
* **c.** It always improves query performance.
* **d.** It can help display cases where a metric is zero or null.
* **e.** It can help ensure consistency in query results.

**Correct Answers:** **b, d, e**

**Explainer:** A backbone (or spine) table establishes a reliable, complete list of entities or dates to `LEFT JOIN` against. This makes complex multi-step transformations easier to build (b), surfaces zero/null rows that would otherwise be missing (d), and keeps definitions consistent across analyses (e). It does not inherently add security or guarantee faster performance.

---

### Question 9

**Which of the following queries will tell you which `locale` segments are present in the `users` table?**

```sql
-- Option A:
SELECT locale, COUNT(*) AS user_count
FROM users
GROUP BY locale

-- Option B:
SELECT DISTINCT locale
FROM users

```

* **a.** Neither A nor B
* **b.** Either A or B
* **c.** Only A
* **d.** Only B

**Correct Answer:** **b** — Either A or B

**Explainer:** Both queries return every unique `locale` value in the `users` table. Option A uses `GROUP BY` and also shows the user count per segment, while Option B uses `DISTINCT` to return just the list of unique values.

---

### Question 10

**Which query would help you check which created dates have associated user records?**

* **a.**
```sql
SELECT DATE(created_timestamp) AS created_date, COUNT() AS user_count
FROM users
GROUP BY created_date

```


* **b.**
```sql
SELECT COUNT(*) AS user_count
FROM users

```


* **c.**
```sql
SELECT MIN(created_timestamp) AS min_date, MAX(created_timestamp) AS max_date
FROM users

```


* **d.**
```sql
SELECT DATE(created_timestamp) AS created_date
FROM users

```



**Correct Answer:** **a** — `SELECT DATE(created_timestamp) AS created_date, COUNT() AS user_count FROM users GROUP BY created_date`

**Explainer:** Casting `created_timestamp` to a date with `DATE()` and grouping by `created_date` summarizes which specific dates appear in `users` along with the count of records on each date. *(In standard SQL, `COUNT()` is written `COUNT(*)`.)*

---

### Answer Key Summary

| Question | Correct Letter(s) | Answer Summary |
| --- | --- | --- |
| **Q1** | **d** | Null values will be replaced with `false`. |
| **Q2** | **d** | `GROUP BY` |
| **Q3** | **a, b** | `WHERE dates.date >= '2025-01-01' AND dates.date <= '2025-01-07'` & `COALESCE(sample_data.count, 0)` |
| **Q4** | **d** | When a column’s value must be compared to an aggregate value. |
| **Q5** | **d** | SQL usually handles repetitive tasks by operating on sets of data rather than by writing traditional loops. |
| **Q6** | **c** | `SELECT MIN(created_timestamp) AS min_date, MAX(created_timestamp) AS max_date FROM users` |
| **Q7** | **c** | It replaces null values with a specified fallback value. |
| **Q8** | **b, d, e** | Facilitates complex transformations; displays zero/null metrics; ensures consistency in query results. |
| **Q9** | **b** | Either A or B |
| **Q10** | **a** | `SELECT DATE(created_timestamp) AS created_date, COUNT() AS user_count FROM users GROUP BY created_date` |

**Compact Sequence:** `1: d | 2: d | 3: a, b | 4: d | 5: d | 6: c | 7: c | 8: b, d, e | 9: b | 10: a`
