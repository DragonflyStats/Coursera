## Glossary

Here is a detailed glossary for **Decode Rasters with Rasterio**, organized alphabetically within core thematic sections so you can quickly reference concepts across Modules 1, 2, and 3.

---

### **A. Core Raster Structure & Data Model**

* **Array (`numpy.ndarray`)**
The underlying grid structure Rasterio uses to represent raster pixel values in Python. A single-band raster is a 2D array with shape `(height, width)`, while a multiband raster is a 3D array with shape `(bands, height, width)`.
* **Array Shape**
The tuple describing the dimensions of a raster array. In Rasterio's convention, multiband arrays are always ordered as **`(bands, height, width)`**—also referred to as `(count, rows, cols)`—rather than the `(height, width, bands)` layout commonly used by image-viewing libraries.
* **Band (Spectral Band / Channel)**
An individual 2D layer within a raster dataset representing a specific measurement or portion of the electromagnetic spectrum (e.g., Red, Green, Blue, Near-Infrared, or elevation). Single-band rasters contain one layer; multiband rasters stack multiple aligned bands together.
* **Band Count (`count`)**
A structural metadata field indicating how many bands/layers are stored inside a raster file. While critical for understanding data structure and indexing, band count does not determine spatial validity, and it remains unchanged when clipping a raster's spatial extent.
* **Band Order**
The intentional sequence in which bands are stored along axis `0` of a multiband raster (for example, Band 1 = Red, Band 2 = NIR). Tracking band order explicitly is essential so downstream calculations index the correct spectral bands.
* **Data Type (`dtype`)**
The numeric format used to store pixel values (e.g., integer types like `uint8`/`int16` or floating-point types like `float32`). Data types determine the valid numeric range, memory footprint, and precision required for calculations like NDVI (which produces continuous decimal values between `-1` and `+1`).
* **GeoTIFF**
A widely used raster file format (`.tif` / `.tiff`) that embeds geospatial metadata—such as CRS, affine transform, and bounds—directly alongside the pixel grid so the data can be accurately positioned in real-world space.
* **Grid**
The regular matrix of equally sized cells (pixels) arranged in rows (`height`) and columns (`width`) that forms a raster dataset.
* **Pixel (Cell)**
The smallest spatial unit in a raster grid, storing a single numeric measurement for the ground area it covers.
* **Raster Data**
Structured spatial data represented as a continuous grid of numeric values whose real-world meaning depends on accompanying metadata, spatial alignment, and context—distinguishing it from plain digital images or black-box files.

---

### **B. Spatial Metadata & Validation**

* **Affine Transform (`transform`)**
A mathematical matrix stored in raster metadata that translates between pixel coordinates (row/column indices) and real-world geographic coordinates. It encodes pixel width, pixel height, rotation, and the coordinates of the raster's upper-left origin. Updating the transform is mandatory after clipping.
* **Bounds (`bounds`)**
The geographic extent of a raster defined by four coordinates: `(left, bottom, right, top)` (minimum X, minimum Y, maximum X, maximum Y). Bounds confirm whether a raster overlaps a study area and must be updated after clipping.
* **Coordinate Reference System (CRS) (`.crs`)**
The spatial reference definition that anchors pixel coordinates to real-world locations on Earth (specifying datum, projection, and units). A CRS mismatch is the first field to check when overlapping rasters appear visually shifted. If `.crs` returns `None`, Rasterio can still open the file, but the raster lacks a reliable spatial reference for alignment.
* **Dimensions (`height` and `width`)**
The number of rows (`height`) and columns (`width`) in the raster grid. Dimensions must match across bands when stacking and must be updated in metadata after clipping.
* **Metadata**
The descriptive spatial and structural attributes accompanying a raster's pixel values—including CRS, transform, bounds, resolution, dimensions, band count, and data type. Professionals inspect metadata first to catch silent errors before running any analysis.
* **Pixel-Level Alignment**
The condition where two or more raster layers or bands share the same CRS, resolution, transform, and grid dimensions so that pixel `(row, col)` in one layer corresponds to the exact same ground location in another. Required for accurate band stacking and NDVI calculations.
* **Resolution**
The ground distance represented by the width and height of a single pixel (e.g., 10 m × 10 m). Resolution controls analytical scale, level of detail, and interpretability.
* **Spatial Extent**
The total geographic area covered by a raster dataset, expressed by its bounding box coordinates.
* **Spatial Validity**
Confirmation that a raster contains reliable, compatible spatial metadata—specifically **CRS**, **bounds**, and **resolution**—allowing it to be accurately positioned and combined with other geospatial datasets.

---

### **C. Clipping, Subsetting & Windowing**

* **Area of Interest (AOI)**
The specific geographic region relevant to an analysis. Constraining rasters to an AOI removes surrounding noise and reduces memory and compute overhead.
* **Bounding Box**
A rectangular spatial envelope defined by minimum and maximum X/Y coordinates used to subset or clip a raster to a target area of interest.
* **Clipping**
The operation of spatially constraining a raster to a smaller extent (such as a bounding box or study area). Clipping reduces data volume and improves processing performance, and requires updating `bounds`, `height`, `width`, and `transform` before saving the output.
* **Window (`rasterio.windows.Window`)**
A Rasterio construct that maps geographic bounds to pixel row/column offsets and dimensions (`col_off`, `row_off`, `width`, `height`), enabling efficient partial reads of large rasters without loading the entire file into memory. Derived directly using the raster's **bounds** and affine **transform**.

---

### **D. Band Stacking & Multiband Analysis**

* **Multiband Raster**
A single raster dataset containing two or more aligned spectral bands stored along a shared grid (shape `(bands, height, width)`). Required when performing multi-spectral calculations like vegetation indices.
* **Near-Infrared (NIR) Band**
A spectral band beyond visible red light strongly reflected by healthy green vegetation. Paired with the Red band to calculate NDVI.
* **NDVI (Normalized Difference Vegetation Index)**
A widely used remote sensing index for assessing vegetation health and density, calculated pixel-by-pixel from aligned **NIR** and **Red** bands:

$$\text{NDVI} = \frac{\text{NIR} - \text{Red}}{\text{NIR} + \text{Red}}$$



Requires pixel-level alignment and a multiband raster containing both Red and NIR bands before calculation.
* **`np.stack()`**
A NumPy function used to combine multiple 2D band arrays of identical dimensions along a **new axis** (typically `axis=0`), producing the 3D `(bands, height, width)` array layout required by Rasterio when writing multiband outputs.
* **Red Band**
The visible red spectral band strongly absorbed by chlorophyll in healthy vegetation. Used alongside the Near-Infrared (NIR) band to compute NDVI.
* **Stacking (Band Stacking)**
The process of combining multiple aligned 2D raster bands (from the same file or separate files) into a single 3D multiband raster array. Requires matching dimensions, matching CRS, and an intentionally defined band order.

---

### **E. Tools & Workflow Concepts**

* **NumPy**
The foundational Python library for numerical array computing. Used alongside Rasterio to inspect array shapes, perform pixel-wise band math (such as NDVI), and stack 2D band arrays into 3D multiband structures via `np.stack()`.
* **Preprocessing Workflow**
The reliable, ordered sequence for preparing satellite imagery before quantitative analysis:

$$\text{Inspect Metadata (CRS, Resolution, Bounds)} \rightarrow \text{Clip Raster to AOI} \rightarrow \text{Stack Aligned Bands} \rightarrow \text{Update Output Metadata}$$


* **Rasterio**
A Python library built for reading, inspecting, subsetting, and writing geospatial raster datasets (such as GeoTIFFs) as NumPy arrays while preserving and managing their spatial metadata.
* **Reproducibility**
The practice of structuring geospatial workflows with explicit metadata validation, documented band order, and verified alignment checks so outputs can be consistently recreated and trusted.
* **Silent Error**
A failure mode where geospatial code runs without raising a Python exception or crash, yet produces spatially shifted, misaligned, or scientifically invalid outputs—typically caused by skipping metadata checks or failing to update `transform`, `bounds`, or `height`/`width` after clipping.
