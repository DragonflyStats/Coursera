This script is a step-by-step hands-on workflow for migrating and exporting data across three different NoSQL database systems: **Cloudant (CouchDB)**, **MongoDB**, and **Apache Cassandra**.

Here is a breakdown of what each section does:

---

### **Exercise 2 — Cloudant Import/Export Data**

* **Setting the Environment Variable:** Sets `CLOUDANTURL` to the API key and database endpoint URL required to authenticate and connect to IBM Cloudant.
* **Exporting to CSV:**
* Uses `couchexport` to extract documents from the `diamonds` database in CSV format and print them to the terminal console.
* Uses shell redirection (`> diamonds.csv`) to save that output into a file named **`diamonds.csv`**.


* **Exporting to JSON:**
* Uses `couchexport` with `--type jsonl` to export documents in JSON Lines format (one JSON object per line) to the terminal.
* Saves this output into a file named **`diamonds.json`**.



---

### **Exercise 3 — MongoDB Import/Export Data**

* **Starting the Server:** Runs `start_mongo` to initialize the MongoDB database daemon.
* **Importing Data:** Uses `mongoimport` to import the JSON data from `diamonds.json` into a collection named `diamonds` inside the `training` database, authenticating as `root` against the `admin` database.


* **Exporting Full Data:** Uses `mongoexport` to dump the entire `diamonds` collection from the `training` database back out to **`mongodb_exported_data.json`**.


* **Exporting Specific Fields to CSV:** Uses `mongoexport` with `--type=csv` and `--fields` to extract only four specific fields (`_id`, `clarity`, `cut`, and `price`) into **`mongodb_exported_data.csv`**.

---

### **Exercise 4 — Cassandra Import/Export Data**

* **Starting the Server:** Runs `start_cassandra` to boot up the Apache Cassandra service.
* **Step 1 — Login:** Launches `cqlsh` (Cassandra Query Language Shell) using username `cassandra` and password credentials.
* **Step 2 — Create Keyspace:** Creates a Cassandra keyspace (the equivalent of a database) named `training` using simple replication with a replication factor of 3.


* **Step 3 — Create Table:** Creates a table named `diamonds` inside the `training` keyspace with schema definition: `id` (integer, Primary Key), `clarity` (text), `cut` (text), and `price` (integer).


* **Step 4 — Bulk Import & Export:**
* Uses Cassandra's `COPY ... FROM` command to load the exported CSV data (`mongodb_exported_data.csv`) into the `diamonds` table.
* Uses `COPY ... TO` to export the data out of Cassandra into a new file named **`cassandra-diamonds.csv`**.





---

### **Exercise 5 — Creating an Index on Cassandra**

* Creates a secondary index named `price_index` on the `price` column of the `diamonds` table in Cassandra. This enables efficient direct querying and filtering by price (e.g., `WHERE price = ...`).



---

### **Exercise 6 — Disconnect from Cassandra**

* Exits the `cqlsh` prompt session back to the standard terminal shell.

---
