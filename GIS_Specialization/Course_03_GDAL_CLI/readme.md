## Module 03: Master GDAL CLI

**Course 3 of 9** in the *Geospatial Foundations & Python Tooling Specialization*  
**Status:** Completed (**December 10, 2026**) | **Grade:** **100%** *(Certificate Earned)*  
**Offered by:** Coursera  
**Taught by:** Professionals in the Industry *(ansrsource instructors, IT)*  
**Level:** Beginner | **Estimated Time:** ~2 hours *(Flexible schedule)*  
**Language:** English *(Subtitles: Arabic, French, Italian, Portuguese (Brazil), Korean, German, Spanish, Japanese)*  
**How to Pass:** Pass all graded assignments to complete the course.

---

## About This Course

*Master GDAL CLI* introduces practical, command-line workflows for preparing raster data for analysis and cloud deployment using **GDAL**. Learners build foundational skills in inspecting raster metadata, making informed reprojection decisions, and optimizing digital elevation models (DEMs) for cloud-based access using **Cloud-Optimized GeoTIFFs (COGs)**.

Rather than relying on default command flags, the course emphasizes **intentional decision-making**—exploring how projection choice, resolution, resampling methods, internal tiling, compression, and overviews affect raster accuracy and performance in real-world geospatial workflows.

**Prerequisites:** Basic familiarity with raster data concepts and comfort using a command-line interface (no prior GDAL experience required).

### Skills You'll Gain
* Geospatial Information and Technology
* Metadata Management
* Cloud Deployment
* Data Manipulation & Data Transformation
* Data Validation
* Geospatial Mapping

---

## Syllabus & Progress Overview

| Module | Title | Focus | Status |
| :---: | :--- | :--- | :--- |
| **1** | **Understanding Raster Data with GDAL** | Inspecting raster metadata first with `gdalinfo` to understand structure before modifying data. | All videos & readings completed |
| **2** | **Reprojecting Raster Data with `gdalwarp`** | Performing reprojection, resampling, and extent control for elevation datasets. | All videos & readings completed |
| **3** | **Creating Cloud-Optimized GeoTIFFs** | Optimizing internal structure, tiling, compression, and overviews with `gdal_translate` and validating COGs. | Graded Assessment: **100%** *(3 min video & 8 min reading left)* |

---

## Module Breakdown

### Module 1: Understanding Raster Data with GDAL
**Overview:** Before modifying raster data, you need to understand what’s inside it. In this module, you review why inspecting raster metadata is a critical first step in any geospatial workflow.

| # | Lesson / Activity | Type | Duration | Status / Grade |
| :-: | :--- | :--- | :---: | :---: |
| 1 | Why Inspection Comes First | Dialogue | 8 min | — |
| 2 | Course Welcome and Introduction | Video | 3 min | Completed |
| 3 | Key Raster Concepts You’ll See in `gdalinfo` Output | Reading | 8 min | Completed |
| 4 | Exploring Raster Structure with `gdalinfo` | Video | 4 min | Completed |
| 5 | Walkthrough - Raster Inspection Checklist | Reading | 3 min | Completed |
| 6 | Hands-On Learning: Raster Inspection Checklist | Practice Assignment | 10 min | Grade: -- |

---

### Module 2: Reprojecting Raster Data with `gdalwarp`
**Overview:** Most raster datasets are delivered in projections that do not match your analysis or cloud requirements. In this module, you review how `gdalwarp` performs reprojection, resampling, and extent control for raster data.

| # | Lesson / Activity | Type | Duration | Status / Grade |
| :-: | :--- | :--- | :---: | :---: |
| 1 | How `gdalwarp` Reprojects Raster Data | Video | 3 min | Completed |
| 2 | Reprojection Pitfalls and Best Practices for Elevation Data | Reading | 8 min | Completed |
| 3 | Walkthrough - Reproject a DEM Using `gdalwarp` | Reading | 3 min | Completed |
| 4 | Hands-On Learning: Reproject a DEM Using `gdalwarp` | Practice Assignment | 10 min | Grade: -- |

---

### Module 3: Creating Cloud-Optimized GeoTIFFs
**Overview:** Understand what truly makes a GeoTIFF cloud-optimized by focusing on how internal structure, tiling, and overviews affect performance and usability in cloud and web-based workflows.

| # | Lesson / Activity | Type | Duration | Status / Grade |
| :-: | :--- | :--- | :---: | :---: |
| 1 | Translating GeoTIFFs to COGs with `gdal_translate` | Video | 3 min | — |
| 2 | Translating GeoTIFF to Cloud-Optimized GeoTIFF: Beyond File Conversion | Dialogue | 8 min | — |
| 3 | Translating and Validating Cloud-Optimized GeoTIFFs for Performance | Reading | 5 min | — |
| 4 | Walkthrough - Convert a Reprojected DEM to COG | Reading | 3 min | — |
| 5 | Hands-On Learning: Convert a Reprojected DEM to COG | Practice Assignment | 10 min | Grade: -- |
| 6 | From Raster Validation to Cloud Optimization | Video | 3 min | — |
| 7 | **Graded Assessment: Professional Raster Processing and Cloud Optimization with GDAL CLI** | **Graded Assignment** | — | **Submitted — Grade: 100%** |

---

## Core Workflow Summary

$$\text{1. Inspect Metadata (}\texttt{gdalinfo}\text{)} \;\longrightarrow\; \text{2. Reproject \& Resample (}\texttt{gdalwarp}\text{)} \;\longrightarrow\; \text{3. Optimize \& Validate COG (}\texttt{gdal\_translate}\text{)}$$

---

## Specialization Context (*Geospatial Foundations & Python Tooling*)
* *Setup Python Geo Stack* *(Course 2 of 9 — Completed Nov 4, 2026 | Grade: 100%)*
* **Master GDAL CLI** *(Course 3 of 9 — Completed Dec 10, 2026 | Grade: 100%)*
* *Decode Rasters with Rasterio* *(Course 4 of 9 — Next Course)*
* *Crunch Vectors with GeoPandas* *(Course 5 of 9)*
