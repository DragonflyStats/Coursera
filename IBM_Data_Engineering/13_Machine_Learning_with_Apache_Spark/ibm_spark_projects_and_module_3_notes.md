# IBM Machine Learning with Apache Spark — Module 3, Projects & Colab Setup

---

## Module 3 Syllabus (7 Components)
* **Component 1 — Real-Time Data Streaming & Processing:** Structured Streaming using DataFrame/Dataset APIs, Update mode for late-arriving data, and end-to-end latency tracking.
* **Component 2 — Interacting with Data via SparkSQL:** Registering DataFrames as temporary views and executing SQL queries alongside DataFrame API transformations.
* **Component 3 — Feature Extraction & Text Processing:** `Tokenizer`, `StopWordsRemover`, and `CountVectorizer`.
* **Component 4 — Feature Engineering & Preprocessing Transformers:** `StringIndexer`, `VectorAssembler`, and `StandardScaler`.
* **Component 5 — Machine Learning Pipeline Design & Ordering:** `StringIndexer` → `VectorAssembler` → `StandardScaler` → Estimator (`LinearRegression` / `LogisticRegression`).
* **Component 6 — ETL Pipeline Operations:** Data validation/cleaning (`.dropna()`, `.dropDuplicates()`, renaming) in the **Transform** phase; saving Parquet in the **Load** phase.
* **Component 7 — Model Persistence & Verification:** Saving with `.write().save()` and reloading with `PipelineModel.load()`.

---

## Final Project: NASA Airfoil Self-Noise Prediction

### Answer Key & Evaluation Metrics (Questions 1–20)
* **Q1:** `1522` — Initial raw row count (`NASA_airfoil_noise_raw.csv`).
* **Q2:** `1503` — Row count after dropping duplicates.
* **Q3:** `1499` — Row count after dropping both duplicates and nulls.
* **Q4:** `SoundLevelDecibels` — Renamed target column.
* **Q5:** `NASA_airfoil_noise_cleaned.parquet` — Saved Parquet dataset filename.
* **Q6:** `1499` — Row count loaded from cleaned Parquet file.
* **Q7:** `VectorAssembler` — Stage 1 of the ML pipeline.
* **Q8:** `StandardScaler` — Stage 2 of the ML pipeline.
* **Q9:** `LinearRegression` — Stage 3 of the ML pipeline.
* **Q10:** `SoundLevelDecibels` — `labelCol` in `LinearRegression`.
* **Q11:** `24.19` *(exact: `24.185951...`)* — Mean Squared Error (MSE).
* **Q12:** `3.86` *(exact: `3.855167...`)* — Mean Absolute Error (MAE).
* **Q13:** `0.51` *(exact: `0.509205...`)* — R-Squared ($R^2$).
* **Q14:** `132.93` — Model intercept.
* **Q15:** `3` — Total number of stages in the pipeline.
* **Q16 (Frequency):** `-3.9740` *(updated run: `-3.9728`)*
* **Q17 (AngleOfAttack):** `-2.3077` *(updated run: `-2.4775`)*
* **Q18 (ChordLength):** `-3.2911` *(updated run: `-3.3818`)*
* **Q19 (FreeStreamVelocity):** `1.4681` *(updated run: `1.5789`)*
* **Q20 (SuctionSideDisplacement):** `-2.0418` *(updated run: `-1.6465`)*

---

## Google Colab Setup & Troubleshooting
* **Python 3.13 / Java Gateway Fix:** Do **not** pin `pyspark==3.1.2`. Install the latest compatible release directly and skip `findspark`:
```python
!pip install pyspark -q
```
* **Task 12 (`parquet_path`) Fix:** Assign the path string before calling `.write.mode("overwrite").parquet(parquet_path)` to avoid `_IncompleteInputError`.