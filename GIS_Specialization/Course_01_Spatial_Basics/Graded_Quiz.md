# Graded Assessment: Foundations of Spatial Thinking and GIS Concepts

---

### Question 1

A teammate reviewing a web map says, “Greenland looks almost as big as Africa. Is the data wrong?” Which explanation best addresses this concern?

* **A.** The map scale is set incorrectly
* **B.** The map projection distorts area, especially near the poles
* **C.** Greenland has grown due to climate change
* **D.** The dataset likely contains outdated country boundaries

**Correct Answer:** **B**

**Explainer:** Flattening a three-dimensional globe onto a two-dimensional screen always introduces distortion. Web Mercator and similar cylindrical projections heavily exaggerate area near the poles, making high-latitude landmasses like Greenland look far larger relative to equatorial regions like Africa than they are in reality.

---

### Question 2

You are asked to choose a map projection for a web application focused on navigation and direction. Why is Web Mercator commonly used for this purpose?

* **A.** It minimizes all types of distortion
* **B.** It preserves area accurately across the map
* **C.** It shows distances correctly at all latitudes
* **D.** It preserves local shape and direction

**Correct Answer:** **D**

**Explainer:** Web Mercator is a conformal projection, meaning angles and local shapes remain accurate. That property keeps compass bearings true and street intersections at their proper angles, which is essential for turn-by-turn navigation even though area and distance become distorted away from the equator.

---

### Question 3

A city analyst wants to map average temperature variation across the city surface. Which data type is most appropriate?

* **A.** Vector points
* **B.** Vector polygons
* **C.** Raster grid
* **D.** Tabular data only

**Correct Answer:** **C**

**Explainer:** Temperature changes continuously across space without sharp, fixed borders. A raster grid divides the city into evenly sized cells (pixels), each holding a numeric temperature value, making it the natural structure for modeling continuous surfaces.

---

### Question 4

A map needs to display individual building footprints and road centerlines. Which data type best supports this requirement?

* **A.** Aggregated surface data
* **B.** Image tiles only
* **C.** Raster
* **D.** Vector

**Correct Answer:** **D**

**Explainer:** Building footprints (polygons) and road centerlines (lines) are discrete features with exact edges and linear paths. Vector data represents these objects precisely using coordinate geometries linked to attribute tables.

---

### Question 5

A non-technical stakeholder assumes a map shows “exact reality.” What is the most accurate response?

* **A.** Maps always show reality exactly as it is
* **B.** Maps represent reality based on design and data choices
* **C.** Maps are neutral and objective
* **D.** Maps only distort information when errors occur

**Correct Answer:** **B**

**Explainer:** Every map is a simplified abstraction of the physical world. Decisions about projection, scale, data structure (vector vs. raster), and classification all shape what a map emphasizes and what it leaves out.

---

### Question 6

A planning team compares two maps of the same area that look noticeably different. What is the most likely reason?

* **A.** One map contains incorrect data
* **B.** One map is zoomed in further
* **C.** The maps use different color schemes
* **D.** Different coordinate systems or projections are used

**Correct Answer:** **D**

**Explainer:** Applying different coordinate reference systems or map projections to the exact same underlying dataset transforms its shapes, sizes, and orientation on a flat plane—causing the two maps to appear visibly different without any error in the source data.

---

### Question 7

Which component defines how coordinates relate to the Earth’s surface?

* **A.** Attribute table
* **B.** Symbolization
* **C.** Datum
* **D.** Legend

**Correct Answer:** **C**

**Explainer:** A datum establishes the smooth mathematical reference surface (an ellipsoid/spheroid) that anchors a coordinate grid to the physical Earth. Without a datum, latitude and longitude values would have no consistent physical tie to real-world locations.

---

### Question 8

A public health analyst wants to identify clusters of disease cases across a city. Which GIS capability best supports this task?

* **A.** Spatial cluster or hot spot analysis
* **B.** Raster color styling
* **C.** Coordinate transformation
* **D.** Simple map labeling

**Correct Answer:** **A**

**Explainer:** Spatial cluster (hot-spot) analysis tests whether geographic events are grouped together more tightly than random chance would explain, allowing analysts to pinpoint statistically significant concentrations of disease cases.

---

### Question 9 *(Select all that apply)*

What are key differences between vector and raster data?

* **A.** Vector data stores values in cells
* **B.** Vector data could be converted to raster data
* **C.** Vector data represents discrete features
* **D.** Raster data represents discrete objects

**Correct Answer:** **B, C**

**Explainer:** Vector data models discrete features (points, lines, and polygons) with distinct boundaries, and it can be converted into a raster grid (rasterization) when combined with continuous layers for modeling. Options A and D reverse the definitions: raster stores values in cells, while vector represents discrete objects.

---

### Question 10 *(Select all that apply)*

Which of the following statements are true?

* **A.** The Goode’s Homolosine Projection better preserves shape and size by creating an interrupted map.
* **B.** The Robinson Projection is designed on balancing distortion across shape, size, and direction.
* **C.** The Web Mercator Projection is the most accurate projection.
* **D.** The Web Mercator projection is the oldest map projection in recorded history.

**Correct Answer:** **A, B**

**Explainer:** Goode’s Homolosine splits the oceans into interrupted lobes to keep continental shapes and sizes closer to true proportions, while the Robinson projection balances distortion across multiple properties for general-purpose world maps. Web Mercator is neither the most accurate globally (due to extreme polar distortion) nor the oldest projection (it was popularized for web mapping in the 21st century).

---

## Answer Key

| Question | Correct Answer(s) |
| --- | --- |
| 1 | **B** |
| 2 | **D** |
| 3 | **C** |
| 4 | **D** |
| 5 | **B** |
| 6 | **D** |
| 7 | **C** |
| 8 | **A** |
| 9 | **B, C** |
| 10 | **A, B** |
