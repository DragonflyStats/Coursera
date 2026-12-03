The primary objective of **Lab 3 (Web Scraping Lab)** in the IBM Data Analyst Capstone is to introduce practical HTML parsing and structured data extraction using Python's `requests` and `BeautifulSoup` libraries before moving on to larger multi-source web scraping tasks (such as collecting programming language and salary data into CSV files).

### Short Review of Lab 3

* **Core Learning Goal:** Teach how to inspect a webpage's underlying Document Object Model (DOM), locate specific HTML tags (`<table>`, `<tr>`, `<td>`), and programmatically extract targeted fields into Python variables.
* **Practical Walkthrough:** Using a structured HTML color reference table (`HTMLColorCodes.html`), the lab demonstrates a standard scraping pipeline:
1. Fetch raw webpage HTML text via an HTTP `GET` request (`requests.get(URL).text`).
2. Parse the HTML string into a navigable tree (`BeautifulSoup(data, "html.parser")`).
3. Inspect table dimensions (identifying the 33 rows and 4 columns) and iterate through row (`<tr>`) and cell (`<td>`) elements to isolate specific columns (`color_name` at index `2` and `color_code` at index `3`).


* **Role in the Capstone Project:** As part of Module 1 (*Data Collection*), Lab 3 serves as the foundational bridge between API-based JSON ingestion (Labs 1–2) and the capstone's subsequent web-scraping deliverable, where you scrape external technology/language popularity tables and export them to `.csv` for analysis.
