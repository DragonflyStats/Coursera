# Crunch Vectors with GeoPandas

**Course 5 of 9** in Coursera’s *Geospatial Foundations & Python Tooling Specialization*  
**Level:** Beginner | **Language:** English | **Format:** 3 Modules + Graded Quiz

## About This Repository

This repository documents coursework, notes, and hands-on exercises from **Crunch Vectors with GeoPandas**—a practical, planning-focused introduction to vector geospatial analysis in Python. Rather than treating geographic data as simple map graphics, the course emphasizes producing accurate, validated, and trustworthy spatial datasets that support real-world reporting and decision-making.

Working through a realistic city-to-county service-territory scenario, learners practice an end-to-end GeoPandas pipeline: connecting disconnected vector layers with spatial joins, aligning geometries for web mapping, and aggregating attributes into clear territory-level summaries.

## Core Workflow & Syllabus

1. **Module 1 — Connect Places: Spatial Joins for Territory Analysis**
   Links city point layers to county polygon boundaries using `gpd.sjoin()`. Focuses on choosing spatial predicates intentionally (`intersects` vs. `within` vs. `contains`), verifying CRS alignment beforehand, and auditing outputs for orphaned points or border-overlap duplicates.

2. **Module 2 — Make It Map-Ready: Reprojection and Aggregation**
   Explores how Coordinate Reference Systems (CRS) govern spatial accuracy and why reprojecting GeoDataFrames to **`EPSG:3857` (Web Mercator)** via `.to_crs()` is required for accurate web basemap alignment. Introduces preparing geometries and attributes for downstream aggregation.

3. **Module 3 — Summarizing and Interpreting Territory Totals**
   Groups joined spatial data into county-level totals using `.groupby()` and `.dissolve()`. Evaluates how aggregation choices (counts, sums, means, missing values) shape stakeholder interpretation and validates rolled-up totals against source records.

## Final Assessment
* **Graded Quiz:** *Building Planning-Ready Spatial Datasets with GeoPandas* (Due Dec 22, 2026)

## Tools Used
* **Python** | **GeoPandas** | **pandas** | **EPSG:3857 (Web Mercator)**
