Here is a clean, GitHub-ready `README.md` for the **Decode Rasters with Rasterio** course, matching the format and structure of your other course repositories:

```markdown
# Decode Rasters with Rasterio

This repository contains my notes, Python scripts, practice exercises, and study guides for **Decode Rasters with Rasterio**, Course 4 of 9 in the *Geospatial Foundations & Python Tooling Specialization* on Coursera.

## Course Overview

* **Platform:** Coursera
* **Instructors:** Professionals in the Industry (ansrsource instructors, IT)
* **Specialization:** Geospatial Foundations & Python Tooling (Course 4 of 9)
* **Level:** Beginner
* **Language:** English
* **How to Pass:** Pass all graded assignments (≥ 80% on the final graded assessment)

### About This Course
*Decode Rasters with Rasterio* is a practical, concept-driven course for working confidently with raster data in Python. Rather than treating rasters as plain images or black-box files, the course frames them as **structured spatial data**—grids of numeric values whose real-world meaning depends on metadata, spatial alignment, and context.

Using **Rasterio** and **NumPy**, learners build a repeatable preprocessing workflow that emphasizes reasoning, metadata validation, and judgment to prevent silent spatial errors.

### Learning Objectives
* Build a clear mental model of raster structure (pixels, grids, bands, and data types).
* Inspect GeoTIFF metadata—including CRS, bounds, resolution, dimensions, and affine transforms—before running analysis.
* Spatially constrain rasters to an area of interest (AOI) using bounding boxes, Rasterio windows, and affine transforms.
* Update output metadata (`bounds`, `height`, `width`, `transform`) accurately after clipping.
* Stack aligned spectral bands (Red and NIR) with `np.stack()` to prepare multiband rasters for vegetation indices such as **NDVI**.

---

## Syllabus & Course Progress

| Module | Topic | Focus | Graded Assessment | Status |
| :--- | :--- | :--- | :--- | :---: |
| **Module 1** | Read and Understand Raster Data | Raster structure, metadata literacy, and GeoTIFF inspection with Rasterio | — | - [x] |
| **Module 2** | Clip Rasters to Your Area of Interest | Bounding boxes, Rasterio windows, affine transforms, and spatial subsetting | — | - [x] |
| **Module 3** | Stack Bands for Multiband Analysis | Array shapes, band order, `np.stack()`, and NDVI preparation | Validating and Preparing Raster Data for Analysis (97.5%) | - [x] |

---

## Module Breakdown

### Module 1: Read and Understand Raster Data
* **Focus:** Shifting from images to structured numeric grids and establishing metadata inspection as the first step before any analysis.
* **Key Topics:** Pixels, grids, bands, data types (`dtype`), CRS, bounds, resolution, affine transforms, and inspecting GeoTIFF metadata in Python with Rasterio.
* **Practice Assignment:** *Hands-On Learning: Inspect a GeoTIFF Before Analysis*

### Module 2: Clip Rasters to Your Area of Interest
* **Focus:** Spatially constraining rasters to remove irrelevant noise and improve processing performance.
* **Key Topics:** Scoping an Area of Interest (AOI), mapping geographic bounds to pixel subsets via `Window` and `transform`, and updating `bounds`, `height`, `width`, and `transform` after clipping.
* **Practice Assignment:** *Hands-On Learning: Prepare a Study-Area Raster for NDVI*

### Module 3: Stack Bands for Multiband Analysis
* **Focus:** Preparing pixel-aligned, multiband rasters required for vegetation indices such as NDVI:
  $$\text{NDVI} = \frac{\text{NIR} - \text{Red}}{\text{NIR} + \text{Red}}$$
* **Key Topics:** Rasterio's `(bands, height, width)` array shape convention, intentional band ordering, matching CRS and dimensions, and stacking 2D band arrays along a new axis with `np.stack()`.
* **Practice Assignment:** *Hands-On Learning: Create a Multiband Raster Ready for NDVI*
* **Graded Assessment:** *Validating and Preparing Raster Data for Analysis* — **Passed (97.50%)**

---

## Core Preprocessing Workflow

```text
1. Inspect Metadata (CRS, Resolution, Bounds)
        │
        ▼
2. Clip Raster to Area of Interest (Bounding Box → Window + Transform)
        │
        ▼
3. Stack Aligned Bands (np.stack along axis=0 with intentional band order)
        │
        ▼
4. Update Output Metadata (bounds, height, width, transform, count)
        │
        ▼
5. Run Downstream Analysis (e.g., NDVI calculation)

```

---

## Repository Structure

```text
Decode-Rasters-with-Rasterio/
├── Module_01_Read_and_Understand_Raster_Data/
│   ├── notebooks/
│   └── notes.md
├── Module_02_Clip_Rasters_to_AOI/
│   ├── notebooks/
│   └── notes.md
├── Module_03_Stack_Bands_for_Multiband_Analysis/
│   ├── notebooks/
│   └── notes.md
├── glossary.md
└── README.md

```

---

## Tools & Libraries

* **Python 3**
* **Rasterio** — Reading, inspecting, windowing, and writing GeoTIFF raster data and metadata
* **NumPy** — Array inspection, band stacking (`np.stack()`), and pixel-wise math

---

## Related Courses in Specialization

* *Discover Spatial Basics*
* *Map Fast in QGIS*
* *Crunch Vectors with GeoPandas*
* **Decode Rasters with Rasterio** *(this repository)*
* *Query Spatial with PostGIS*
* *Automate QGIS with PyQGIS*

```

```
