## Module 5: APIs and Data Collection — Glossary

### APIs & HTTP Requests

* **API (Application Programming Interface):** A software intermediary that allows two applications to communicate and exchange data with each other programmatically.
* **REST API (Representational State Transfer API):** A common web-based API architecture that uses standard HTTP methods to retrieve, send, update, or delete resources over the internet.
* **Endpoint:** A specific URL where an API can be accessed by a client application to retrieve or send data.
* **HTTP (Hypertext Transfer Protocol):** The underlying communication protocol used on the web to send requests from a client (like your Python script) to a server and return responses.
* **`GET` Request:** An HTTP method used to request and retrieve data from a specified server resource without modifying it.
* **`requests` Library:** A widely used Python library for sending HTTP requests (such as `requests.get(url)`) and handling responses.
* **Status Code:** A three-digit numeric code returned by a web server indicating the result of an HTTP request (e.g., `200 OK` means the request succeeded).


* **Query Parameters:** Key-value pairs appended to the end of a URL (or passed via a dictionary in `requests`) to filter, customize, or specify the data requested from an API.
* **JSON (JavaScript Object Notation):** A lightweight, text-based, key-value data interchange format commonly returned by REST APIs, which maps naturally to Python dictionaries and lists.

---

### Web Scraping & HTML

* **Web Scraping:** The automated process of fetching web pages and extracting specific structured or unstructured data from their HTML source code.
* **HTML (Hypertext Markup Language):** The standard markup language used to structure content on web pages using nested elements called tags.
* **HTML Tag:** A marker enclosed in angle brackets (such as `<table>`, `<tbody>`, `<tr>`, `<td>`, or `<a>`) that defines the structure or meaning of content on a web page.


* **HTML Attribute:** Additional information placed inside an opening HTML tag (such as `href` or `title`) that provides properties or metadata for that element.


* **DOM (Document Object Model):** The tree-like representation of a web page's HTML structure that parsers navigate to locate and extract specific elements.
* **BeautifulSoup (`bs4`):** A Python library used to parse HTML and XML documents, navigate the DOM tree, and search for tags and attributes (e.g., using `find_all()`).


* **HTML Parser (`html.parser`):** The built-in Python engine passed to BeautifulSoup to interpret raw HTML text and convert it into a searchable object.


* **`pandas.read_html()`:** A convenient Pandas function that automatically locates and extracts HTML `<table>` elements directly from a web page or string into a list of DataFrames.

---

### File Formats & Data Collection Pipelines

* **CSV (Comma-Separated Values):** A plain-text tabular file format where each line represents a row and values are separated by commas, commonly loaded and saved using Pandas (`read_csv`, `to_csv`).


* **XML (Extensible Markup Language):** A hierarchical markup format that uses custom tags to store and transport structured data.
* **Structured Data:** Highly organized data that fits neatly into predefined rows and columns (such as CSV files, SQL tables, or Pandas DataFrames).
* **Unstructured Data:** Data without a predefined tabular schema (such as raw HTML text, web pages, or free-form documents) that requires parsing and cleaning before analysis.
* **ETL (Extract, Transform, Load):** The standard data engineering workflow of extracting raw data from sources (APIs, web scraping, files), transforming/cleaning it into the required format, and loading it into a destination such as a CSV file or database.
