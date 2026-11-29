### Project Overview & Role

In the **Extracting and Visualizing Stock Data** project (part of the IBM Python Project for Data Science), you take on the role of a Data Scientist or Data Analyst working for a startup investment firm. Your objective is to extract financial metrics—specifically historical share prices and quarterly revenue—from multiple data sources using Python APIs and web scraping, clean and structure the datasets, and visualize the results in a dual-panel dashboard to uncover patterns and investment insights.

---

### Technical Stack & Libraries

* **`yfinance`:** Queries Yahoo Finance APIs to retrieve full historical daily trading data (`Open`, `High`, `Low`, `Close`, `Volume`, `Dividends`, `Stock Splits`).
* **`requests` & `BeautifulSoup`:** Downloads raw HTML pages from web archives and parses DOM table elements (`<tbody>`, `<tr>`, `<td>`) to extract quarterly financial statements.
* **`pandas`:** Structures tabular DataFrames, performs index resets, cleans string formatting via regular expressions, filters null/empty records, and parses timestamps.
* **`matplotlib` (updated from `plotly`):** Renders static, two-panel time-series line charts comparing share price against quarterly revenue on a shared chronological axis—updated specifically so static image outputs embed cleanly during automated MARK AI grading.

---

### Step-by-Step Workflow Breakdown

#### 1. Visualization Architecture (`make_graph`)

Before extracting data, the notebook defines a reusable helper function `make_graph(stock_data, revenue_data, stock)` that:

* Filters historical share price records up to `2021-06-14` and quarterly revenue records up to `2021-04-30`.
* Initializes a two-row subplot figure (`2 x 1`) sharing a synchronized date x-axis.
* Plots historical closing share price ($US) in the top panel and quarterly revenue ($US Millions) in the bottom panel.

#### 2. Tesla (`TSLA`) Data Extraction & Cleaning (Questions 1 & 2)

* **Stock Price Extraction:** Instantiates a `yf.Ticker("TSLA")` object, pulls the complete historical record using `.history(period="max")`, resets the date index into a standard column with `.reset_index(inplace=True)`, and inspects the first five rows via `.head()`.


* **Quarterly Revenue Web Scraping:** Fetches the Tesla revenue HTML page via `requests.get()`, parses the HTML tree with `BeautifulSoup`, iterates through the rows of the second `<tbody>` table to build the `tesla_revenue` DataFrame (`Date` and `Revenue`), strips commas and dollar signs using regex (`',|\$'`), drops missing or empty strings, and verifies the latest entries via `.tail()`.



#### 3. GameStop (`GME`) Data Extraction & Cleaning (Questions 3 & 4)

* **Stock Price Extraction:** Instantiates `yf.Ticker("GME")`, extracts the maximum available trading history starting from February 13, 2002, resets the index in place, and previews the earliest rows using `.head()`.


* **Quarterly Revenue Web Scraping:** Downloads the GameStop revenue HTML page, parses the second table with `BeautifulSoup` into `gme_revenue`, applies the same regex currency stripping and null/empty string filtering, and outputs the final five quarters using `.tail()`.



#### 4. Dashboard Visualization & Comparative Analysis (Questions 5 & 6)

Calling `make_graph` on both cleaned datasets produces two contrasting financial case studies:

* **Tesla (`make_graph(tesla_data, tesla_revenue, 'Tesla')`):** Demonstrates strong fundamental alignment—both quarterly revenue (climbing past $10 billion) and share price (surging toward $300 split-adjusted) experienced sustained, parallel growth between 2018 and 2021.


* **GameStop (`make_graph(gme_data, gme_revenue, 'GameStop')`):** Highlights a sharp divergence between market valuation and underlying fundamentals—quarterly revenue remained bound within a predictable Q4 holiday seasonal cycle (~$1B–$3.7B) without upward growth, while share price spiked dramatically past $80 in early 2021 due to retail short-squeeze trading dynamics rather than revenue expansion.



---

### Deliverables & Evaluation Format

To complete the assignment, you execute all cells sequentially so every DataFrame preview (`.head()`, `.tail()`) and static Matplotlib visualization is saved inline, then submit the completed `.ipynb` notebook to the automated MARK AI grader (and/or capture cell screenshots for peer review).
