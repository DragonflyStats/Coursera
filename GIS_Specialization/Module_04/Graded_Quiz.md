## *Decode Rasters with Rasterio*

### **Question 1**

**You load a GeoTIFF and notice it visually overlaps your study area, but when you overlay it with another raster, features appear shifted. Which metadata field should you check first?**

* **A.** Resolution
* **B.** Bounds
* **C.** Band count
* **D.** Coordinate Reference System (CRS)

**Correct Answer:** **D**

**Explainer:** CRS defines how raster coordinates map to real-world space. If two rasters use different CRS definitions, features may appear shifted even when their extents visually overlap.

---

### **Question 2**

**You are validating a GeoTIFF before analysis. Which metadata fields directly help you confirm spatial validity? (Select all that apply.)**

* **A.** Coordinate Reference System (CRS)
* **B.** Resolution
* **C.** Band count
* **D.** Bounds

**Correct Answers:** **A, B, D**

**Explainer:** **CRS** defines how the raster aligns with geographic space, **Resolution** determines how much ground each pixel represents, and **Bounds** confirm geographic coverage over the study area. Band count describes the number of spectral/data channels rather than spatial validity.

---

### **Question 3**

**A raster’s `.crs` attribute returns `None`. What is the most likely risk of using this raster as-is?**

* **A.** The raster lacks reliable spatial reference
* **B.** The raster cannot contain multiple bands
* **C.** The raster cannot be opened in Rasterio
* **D.** Pixel values may be corrupted

**Correct Answer:** **A**

**Explainer:** Rasterio can still open the file and read its pixel values and bands, but without CRS information the raster cannot be accurately aligned with other spatial datasets.

---

### **Question 4**

**Why do geospatial analysts typically clip rasters before running detailed analysis? (Select all that apply.)**

* **A.** To standardize CRS across datasets
* **B.** To reduce data to a relevant study area
* **C.** To improve processing performance
* **D.** To convert rasters into multiband format

**Correct Answers:** **B, C**

**Explainer:** Clipping removes irrelevant areas to focus analysis on the region of interest and produces smaller raster subsets that require less memory and processing time. It does not change CRS or convert rasters into multiband format.

---

### **Question 5**

**After clipping a raster using a bounding box, which metadata elements must be updated before saving the output? (Select all that apply.)**

* **A.** Transform
* **B.** Band count
* **C.** Height and width
* **D.** Bounds

**Correct Answers:** **A, C, D**

**Explainer:** Clipping changes the geographic extent (**bounds**), reduces the pixel array dimensions (**height and width**), and shifts the origin recorded in the affine **transform**. Band count remains unchanged.

---

### **Question 6**

**Which Rasterio concepts are directly involved in converting geographic bounds into a clipped raster subset? (Select all that apply.)**

* **A.** Coordinate Reference System (CRS)
* **B.** Window
* **C.** Transform
* **D.** Resolution

**Correct Answers:** **B, C**

**Explainer:** A raster **Window** maps spatial bounds to pixel indices for efficient subset reads, and the affine **Transform** converts between geographic coordinates and pixel positions. Per the course grading feedback, **CRS** defines overall spatial reference but is not used directly to compute pixel windows.

---

### **Question 7**

**You are preparing data to calculate NDVI. Which raster conditions are required before calculation? (Select all that apply.)**

* **A.** Updated bounds after clipping
* **B.** Pixel-level alignment between spectral bands
* **C.** A multiband raster containing Red and NIR bands
* **D.** Increased spatial resolution

**Correct Answers:** **B, C**

**Explainer:** Because $\text{NDVI} = \frac{\text{NIR} - \text{Red}}{\text{NIR} + \text{Red}}$ compares values pixel-by-pixel, you need a multiband raster containing both the **Red** and **Near-Infrared (NIR)** bands with strict pixel-level alignment.

---

### **Question 8**

**When stacking bands into a multiband raster, which conditions must be met? (Select all that apply.)**

* **A.** Bands must share the same CRS
* **B.** Bands must come from separate files
* **C.** Bands must have the same dimensions
* **D.** Band order must be defined intentionally

**Correct Answers:** **A, C, D**

**Explainer:** Stacking arrays into `(bands, height, width)` requires identical height and width dimensions and a shared CRS so pixels represent the same locations, while intentional band ordering ensures downstream formulas like NDVI index the correct bands. Bands do not have to come from separate files.

---

### **Question 9**

**What does `np.stack()` do when creating a multiband raster?**

* **A.** Clips raster extent
* **B.** Combines multiple arrays along a new axis
* **C.** Reprojects raster data
* **D.** Updates raster metadata

**Correct Answer:** **B**

**Explainer:** `np.stack()` adds a new axis (typically `axis=0`) to combine multiple 2D `(height, width)` arrays into a 3D `(bands, height, width)` multiband raster structure.

---

### **Question 10**

**You are preparing satellite imagery for an NDVI agronomy study. Which steps represent a correct and complete preprocessing workflow? (Select all that apply.)**

* **A.** Update metadata after clipping and stacking
* **B.** Inspect CRS and resolution before processing
* **C.** Calculate NDVI before validating spatial alignment
* **D.** Inspect metadata → clip raster → stack bands

**Correct Answers:** **A, B, D**

**Explainer:** Inspecting CRS and resolution first helps prevent misalignment and scale errors; following *inspect metadata → clip raster → stack bands* and updating metadata afterward ensures the dataset is structurally and spatially valid before running NDVI.

---

### **Answer Key Summary**

| Q# | Option(s) | Correct Answer Text |
| --- | --- | --- |
| **Q1** | **D** | Coordinate Reference System (CRS) |
| **Q2** | **A, B, D** | Coordinate Reference System (CRS); Resolution; Bounds |
| **Q3** | **A** | The raster lacks reliable spatial reference |
| **Q4** | **B, C** | To reduce data to a relevant study area; To improve processing performance |
| **Q5** | **A, C, D** | Transform; Height and width; Bounds |
| **Q6** | **B, C** | Window; Transform *(CRS excluded)* |
| **Q7** | **B, C** | Pixel-level alignment between spectral bands; A multiband raster containing Red and NIR bands |
| **Q8** | **A, C, D** | Bands must share the same CRS; Bands must have the same dimensions; Band order must be defined intentionally |
| **Q9** | **B** | Combines multiple arrays along a new axis |
| **Q10** | **A, B, D** | Update metadata after clipping and stacking; Inspect CRS and resolution before processing; Inspect metadata → clip raster → stack bands |
