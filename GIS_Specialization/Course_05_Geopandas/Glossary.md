Here is a detailed glossary for **Crunch Vectors with GeoPandas** (Course 5 of 9 in Coursera’s *Geospatial Foundations & Python Tooling Specialization*), organized alphabetically within core thematic sections to match the format of your *Decode Rasters with Rasterio* glossary.

---

### **A. Vector Data Model & Core GeoPandas Structures**

* **Attribute Table**
The tabular portion of a vector dataset containing non-spatial descriptive fields (such as `city_name`, `county_name`, or `population`) alongside each feature's geometry.
* **GeoDataFrame (`gpd.GeoDataFrame`)**
GeoPandas’ core tabular data structure. It extends a pandas `DataFrame` by adding a specialized `geometry` column, enabling spatial operations (joins, reprojections, dissolves) alongside standard pandas workflows (`.groupby()`, filtering, aggregation).
* **Geometry Column (`geometry`)**
The active spatial column inside a `GeoDataFrame` storing vector shapes (Points, LineStrings, or Polygons) for each row.
* **Point Geometry**
A zero-dimensional vector feature representing a discrete `(x, y)` location—used in this course to represent **cities**.
* **Polygon Geometry**
A two-dimensional vector feature enclosed by boundary rings representing an area—used in this course to represent **counties** and **service territories**.
* **Service Territory**
A defined geographic area (such as a county or administrative district) used by planners and analysts to roll up metrics, evaluate demand, and allocate resources.
* **Vector Data**
Geospatial data representing discrete real-world features as points, lines, or polygons linked to descriptive attribute tables.

---

### **B. Spatial Joins & Predicates (Module 1)**

* **`contains` (Spatial Predicate)**
A spatial relationship where the left geometry completely encloses the right geometry (e.g., *county polygon **contains** city point*). Points resting strictly on the boundary line are excluded.
* **Duplicate Rows (One-to-Many Join Issue)**
A common spatial join pitfall where a single point resting on a shared border matches multiple polygons (especially under `intersects`), silently inflating downstream row counts and territory totals.
* **Invalid / Missing Geometries**
Corrupted, self-intersecting, empty, or `None` geometry records that can cause spatial joins to fail or drop valid features. Always inspected prior to joining.
* **`intersects` (Spatial Predicate)**
An inclusive spatial relationship that matches whenever two geometries share any portion of space—including interiors *or* boundaries. Useful for avoiding dropped border points, though it requires checking for duplicates on shared boundaries.
* **Left Join (`how="left"`)**
A join mode in `gpd.sjoin()` that preserves every row from the left `GeoDataFrame` (e.g., all cities), even if no matching county polygon is found—making it easy to audit unmatched (`NaN`) records.
* **Orphaned / Unmatched Records**
Features (such as coastal cities falling slightly outside generalized county polygons) that receive `NaN` attributes after a left spatial join.
* **Spatial Join (`gpd.sjoin()`)**
An operation that merges attributes from two `GeoDataFrame`s based on their **geographic relationship** in space rather than a shared tabular ID column.
* **Spatial Predicate (`predicate`)**
The geometric rule passed to `gpd.sjoin()` (e.g., `intersects`, `within`, `contains`, `touches`, `overlaps`) defining what qualifies as a match between two features.
* **Tabular Join**
A traditional database/pandas merge that links rows using matching attribute values (such as `county_id`) rather than spatial position.
* **`touches` / `overlaps`**
Specialized spatial predicates: `touches` matches only when boundaries meet without sharing interior area; `overlaps` applies to same-dimension geometries (such as two polygons) that partially share area.
* **`within` (Spatial Predicate)**
The inverse of `contains`: matches when the left geometry lies strictly inside the right geometry (e.g., *city point **within** county polygon*).

---

### **C. Coordinate Reference Systems & Reprojection (Module 2)**

* **Coordinate Reference System (CRS) (`.crs`)**
The spatial reference definition that maps raw `(x, y)` coordinates to real-world locations on Earth. Two layers **must** share the exact same CRS before running a spatial join.
* **CRS Mismatch**
Attempting to join or overlay datasets stored in different coordinate systems (for example, degrees vs. meters), resulting in silent misalignments, shifted layers, or empty joins.
* **`EPSG:3857` (Web Mercator)**
The standard projected coordinate reference system measured in **meters**, required by modern web mapping libraries and tile servers so vector layers align accurately over web basemaps. *(Note: Preserves local angles/shapes for display, though it distorts area toward the poles.)*
* **`EPSG:4326` (WGS 84)**
A global geographic coordinate reference system locating points in angular **degrees** of latitude and longitude.
* **Geographic CRS vs. Projected CRS**
A geographic CRS defines locations on a 3D curved surface in degrees (e.g., `EPSG:4326`), whereas a projected CRS flattens locations onto a 2D plane in linear units like meters (e.g., `EPSG:3857`).
* **Reprojection (`.to_crs()`)**
The mathematical transformation of geometry coordinates from one CRS to another so layers align properly. Distinct from **`.set_crs()`**, which only *labels* missing CRS metadata without recalculating coordinates.

---

### **D. Aggregation, Validation & Planning-Ready Outputs (Module 3)**

* **Aggregation**
The process of collapsing granular records (individual cities) into summary metrics (county- or territory-level totals, counts, or averages) to support decision-making and resource allocation.
* **`.dissolve()`**
A GeoPandas method that performs **both spatial and attribute aggregation**: it merges all geometries sharing a common group key into a single multi-part geometry while summarizing numeric columns via `aggfunc`.
* **`.groupby()`**
A pandas/GeoPandas method used for **tabular aggregation**: groups rows by a unique territory identifier (e.g., `county_id` or `county_name`) to compute counts, sums, or means without merging geometries.
* **Planning-Ready Dataset**
A spatial dataset that is both **spatially aligned** (reprojected to `EPSG:3857` for web mapping) and **analytically validated** (reconciled, duplicate-free territory-level summaries ready for stakeholder decisions).
* **Reconciliation / Validation**
Post-join and post-aggregation auditing checks—such as confirming one row per territory after grouping, comparing record counts before and after aggregation, verifying CRS alignment, and confirming totals match source records—to ensure numbers are trustworthy before publication.
