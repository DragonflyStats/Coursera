## Module 01

## Module 1: Why Maps Need a Reference System

Module 1 establishes the conceptual bedrock of Geographic Information Systems (GIS): **every flat map is a deliberate compromise**, and understanding the mathematical framework behind that compromise is essential before working with any spatial data or mapping tool.

### 1. The Core Problem: Flattening a 3D Earth

The Earth is an irregular, three-dimensional oblate spheroid—not a flat plane and not even a perfect sphere. Whenever a mapmaker, web application, or analyst represents the globe on a flat screen or sheet of paper, spatial relationships cannot all be preserved simultaneously. A map must therefore rely on a **Coordinate Reference System (CRS)** to anchor locations accurately and define the rules governing how 3D reality is translated onto a 2D surface.

### 2. Anatomy of a Coordinate Reference System (CRS)

Rather than treating coordinates as raw, self-explanatory numbers, Module 1 breaks a reference system down into its key building blocks:

* **Datum:** The foundational reference surface that ties a coordinate grid to the physical Earth. Because the Earth's surface is bumpy and uneven, a datum defines a smooth mathematical approximation (an ellipsoid/spheroid) and aligns it to the Earth's shape and position. If two datasets use different datums, the exact same latitude/longitude numbers can point to noticeably different spots on the ground.
* **Geographic Coordinate System (GCS):** Uses a datum paired with angular units (latitude and longitude) to locate features on the 3D globe.
* **Map Projection (Projected Coordinate System):** The mathematical transformation that takes those 3D angular coordinates and projects them onto a flat, 2D plane using linear units (such as meters or feet).

### 3. The Inevitability of Distortion

Flattening a curved surface always introduces distortion in at least one of four fundamental spatial properties:

1. **Area (Size)**
2. **Shape (Conformality)**
3. **Distance**
4. **Direction (Angles)**

Because no single flat map can preserve all four properties globally, choosing a projection is really choosing *which* properties matter most for a given task and *where* distortion is acceptable. Different projections make fundamentally different trade-offs:

* **Web Mercator:** Commonly used in interactive web maps because it preserves **local shape and direction** (angles remain true, making it well-suited for turn-by-turn navigation). However, it severely **exaggerates area near the poles**—creating the classic misconception that landmasses like Greenland are nearly as large as Africa, when Africa is actually many times larger.
* **Robinson Projection:** A compromise projection designed to **balance distortion** across shape, size, and direction for visually pleasing, general-purpose world maps without optimizing strictly for any single property.
* **Goode’s Homolosine Projection:** An interrupted map that splits the oceans into lobes to **better preserve both shape and size** across the continents.

### 4. Maps as Informed Design Choices

A recurring theme throughout the module is dispelling the myth that a map shows "exact, objective reality." Two maps of the exact same region can look dramatically different—not because one contains erroneous data, but because they use different coordinate systems, projections, or scales. Every map is a representation shaped by deliberate design and data choices.

### 5. Communicating Distortion to Non-GIS Stakeholders

Module 1 closes with a practical, workplace-focused skill: explaining these technical trade-offs in plain language. In a professional setting, teammates reviewing a web map will often question why high-latitude regions look disproportionately large or why shapes shift when switching platforms. Being able to calmly explain that the underlying dataset is accurate—and that the visual exaggeration is an intentional artifact of the chosen projection (like Web Mercator)—builds credibility and prevents flawed spatial decision-making.
