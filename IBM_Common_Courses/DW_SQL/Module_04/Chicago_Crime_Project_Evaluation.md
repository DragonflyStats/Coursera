The four exercise questions visible across the Coursera Project Evaluation (Quiz) screenshots draw directly from the standard IBM Data Science / Data Engineering Chicago Crime SQL lab. Each question assesses a core SQL querying skill—ranging from basic syntax structure to dataset-specific execution—while also exhibiting a few notable quirks in how the assessment was authored.
Question-by-Question Analysis
 * Question 1: Total Record Count
   * Prompt: "PROBLEM 1: Find the total number of crimes recorded in the Chicago crime table"
   * Tested Skill: Distinguishing between aggregate functions (COUNT(*)) and table references (FROM chicago_crime).
   * Distractor Design: The incorrect options test classic beginner inversions, such as placing the table name inside the COUNT() function (select count(chicago_crime) from database) or querying the wrong table from the same lab environment (chicago_public_schools).
   * Correct Answer: select count(*) from chicago_crime
 * Question 2: Row Truncation
   * Prompt: "PROBLEM 2: Retrieve the first 10 rows from the CRIME table"
   * Tested Skill: Applying row-limiting clauses (LIMIT 10) alongside wildcard column selection (SELECT *).
   * Distractor Design: The distractors mix natural-language phrasing (select the first 10 rows...) with invalid function-style syntax (select limit(10) from chicago_crime and select count(10) chicago_crime).
   * Correct Answer: select * from chicago_crime limit 10
 * Question 3: Conditional Aggregation
   * Prompt: "PROBLEM 3: How many crimes involve an arrest"
   * Tested Skill: Moving beyond syntax recognition to actual query execution (SELECT COUNT(*) FROM chicago_crime WHERE ARREST = TRUE) against the course's specific subset of the Chicago Crime dataset.
   * Distractor Design: Includes near-miss numerical values (165 vs. 163) alongside order-of-magnitude traps (16 and 0) to verify that the learner actually ran the query rather than guessing.
   * Correct Answer: 163
 * Question 4 (Preview): Deduplicated Filtering
   * Prompt: "PROBLEM 4: Which unique types of crimes have been recorded at GAS STATION"
   * Tested Skill: Combining SELECT DISTINCT with a string-matched WHERE filter (LOCATION_DESCRIPTION = 'GAS STATION') to extract categorical values (THEFT, NARCOTICS, ROBBERY, CRIMINAL TRESPASS).
Overall Assessment of the Quiz Design
| Dimension | Evaluation |
|---|---|
| Skill Progression | Well-scaffolded. Moves logically from read-only syntax verification (Questions 1–2) to live dataset querying and output verification (Questions 3–4). |
| Table Naming Consistency | Inconsistent. Question 1 refers to "the Chicago crime table", Question 2 asks about "the CRIME table", and Question 4 references "the Chicago crime dataset", even though every SQL option hardcodes the table name as chicago_crime. |
| SQL Dialect Alignment | Mixed. While older iterations of this IBM lab ran on Db2 (which uses FETCH FIRST 10 ROWS ONLY), Question 2 standardizes on LIMIT 10, aligning the assessment with SQLite/MySQL environments. |
| Anti-Guessing Rigor | Effective in later items. Questions 1 and 2 can be solved purely by eliminating invalid SQL syntax without running code, whereas Questions 3 and 4 require executing queries against the exact course CSV/database subset. |
