## Module 02

## Module 2: How Spatial Data Is Represented

Module 2 bridges the gap between map theory and digital implementation. Once a coordinate reference system establishes *where* features sit on the Earth, the next foundational question is *how* a Geographic Information System (GIS) actually stores those features as digital data. The module introduces the two primary spatial data models—**vector** and **raster**—and focuses on how choosing the right structure directly shapes both spatial analysis and map readability.

### 1. From Map Distortion to Data Choices

Building on Module 1's takeaway that every flat map involves deliberate design trade-offs, Module 2 shifts the lens to digital data representation. Real-world geography is infinitely complex, so GIS simplifies it into structured digital models. Analysts rarely ask just "is the data accurate?"—they ask "is this feature best represented as a discrete object with sharp boundaries, or as a continuous surface that varies across space?"

### 2. Vector Data: Modeling Discrete Features

The **vector** data model represents real-world objects that have clear, distinct locations or boundaries using exact geometry anchored by coordinates:

* **Points:** Single coordinate pairs for zero-dimensional features (e.g., individual trees, utility poles, disease case locations, or weather stations).
* **Lines (Polylines):** Connected sequences of points for linear features (e.g., road centerlines, rivers, or transit routes).
* **Polygons:** Closed loops of connected lines for enclosed areas (e.g., individual building footprints, country borders, land parcels, or lakes).

Every vector feature is typically paired with an **attribute table**, storing descriptive information about that geometry (such as a building's height, a road's name, or a parcel's zoning status). Vector data excels when precision, sharp edges, and crisp linear or boundary definitions are required.

### 3. Raster Data: Modeling Continuous Surfaces

The **raster** data model divides space into a regular grid of equally sized cells (pixels), where each cell stores a single numeric value representing a condition at that location. Rather than drawing crisp outlines around individual objects, raster data models phenomena that change continuously across an area:

* **Examples:** Average temperature variation across a city, elevation, rainfall intensity, satellite imagery, or continuous pollution surfaces.
* **Resolution Trade-off:** Because a grid approximates curves with squares, the clarity of a raster map depends on cell size. Smaller cells capture finer detail but require substantially more storage and processing power, while larger cells keep files lightweight at the expense of local precision.

### 4. Comparing and Converting Between Models

Module 2 emphasizes that vector and raster are not mutually exclusive—each has distinct strengths depending on the analytical question, and GIS workflows frequently move between them:

* **Key Distinction:** Vector data models *discrete objects* with coordinates and geometries; raster data stores *values in grid cells* to model continuous surfaces.
* **Model Conversion:** Vector data can be converted into raster data (a process known as *rasterization*) when an analyst needs to combine discrete boundaries with continuous grid layers—for example, overlaying land-use polygons with elevation or temperature grids for spatial modeling.

| Feature | Vector Data | Raster Data |
| --- | --- | --- |
| **Structure** | Points, lines, and polygons | Regular grid of cells (pixels) |
| **Best Suited For** | Discrete features with sharp boundaries | Continuous surfaces varying across space |
| **Common Examples** | Building footprints, road centerlines, borders | Temperature, elevation, satellite imagery |
| **Attribute Storage** | Rich attribute tables linked to geometries | Single value per cell per band/layer |

### 5. Making Data Type Decisions in Practice

The module closes with a decision-making scenario focused on matching data structures to real-world tasks—such as visualizing population density or evaluating environmental conditions. Rather than defaulting to whichever dataset happens to be on hand, effective spatial thinking requires matching the data model to the question being asked:

* Mapping **individual building footprints and road centerlines** calls for **vector** data.
* Mapping **average temperature variation across a city** calls for a **raster** grid.
* Explaining why a chosen representation fits the task ensures downstream maps accurately reflect the underlying phenomenon instead of obscuring patterns or misrepresenting boundaries.
