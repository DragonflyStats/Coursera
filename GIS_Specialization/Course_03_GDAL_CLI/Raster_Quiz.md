Here are the correct answers, option orderings, and brief explanations for all 10 GDAL, raster reprojection, and Cloud-Optimized GeoTIFF (COG) questions:

-------------
### Question 1
You are preparing a raster from an external source under a tight deadline. A teammate suggests skipping inspection and moving straight to reprojection. Based on the coach dialogue, what is the most important reason to inspect the raster first?
 * Options:
   * A (1st) — Inspection validates assumptions before errors propagate.
   * B (2nd) — Inspection is only necessary for cloud publishing.
   * C (3rd) — Inspection improves processing speed.
   * D (4th) — Inspection automatically corrects metadata issues.
 * Correct Answer: A (1st option) — Inspection validates assumptions before errors propagate.
 * Explanation: Inspecting metadata (such as CRS, extent, resolution, and nodata values) catches missing or corrupted properties upfront so silent errors are not baked into downstream reprojections and analyses.

-------------
### Question 2
Why is pixel size (resolution) an important detail to confirm when reviewing GDALinfo output?
 * Options:
   * A (1st) — It affects analytical accuracy and may change during reprojection.
   * B (2nd) — It only matters for visualization.
   * C (3rd) — It determines the coordinate reference system.
   * D (4th) — It controls how many raster bands exist.
 * Correct Answer: A (1st option) — It affects analytical accuracy and may change during reprojection.
 * Explanation: Pixel resolution defines the spatial granularity of measurements and can shift automatically during gdalwarp reprojection unless explicitly controlled.

-------------
### Question 3
You run gdalinfo and notice the raster’s coordinate reference system is missing. What should you do before running gdalwarp?
 * Options:
   * A (1st) — Assign or investigate the correct CRS.
   * B (2nd) — Reproject the raster anyway.
   * C (3rd) — Ignore the issue if the raster looks correct visually.
   * D (4th) — Convert the raster to a Cloud-Optimized GeoTIFF.
 * Correct Answer: A (1st option) — Assign or investigate the correct CRS.
 * Explanation: gdalwarp cannot transform coordinates accurately without knowing the source coordinate system, so you must verify and assign the source CRS (e.g., via gdal_edit.py -a_srs or gdal_translate -a_srs) first.

-------------
### Question 4
You are choosing a target projection for a statewide DEM used for terrain analysis and web visualization. What is the most important factor to consider before running gdalwarp?
 * Options:
   * A (1st) — Using a commonly adopted CRS without further evaluation.
   * B (2nd) — Choosing a projection based on accuracy, scale, and intended downstream use.
   * C (3rd) — Selecting the projection that processes fastest.
   * D (4th) — Keeping the original projection to avoid changing values.
 * Correct Answer: B (2nd option) — Choosing a projection based on accuracy, scale, and intended downstream use.
 * Explanation: Projection selection must balance geometric accuracy at the statewide scale against downstream requirements (such as metric planar units for terrain derivatives vs. web-mapping compatibility).

-------------
### Question 5
Why are unintended resolution changes during reprojection especially risky for elevation data?
 * Options:
   * A (1st) — They only affect how the DEM looks visually.
   * B (2nd) — They can alter terrain characteristics and derived analyses.
   * C (3rd) — They always increase elevation accuracy.
   * D (4th) — They only matter for vector datasets.
 * Correct Answer: B (2nd option) — They can alter terrain characteristics and derived analyses.
 * Explanation: Over-coarsening or overly fine resampling smooths peaks and valleys or introduces artifacts, directly distorting derived products like slope, aspect, watershed delineation, and flood modeling.

-------------
### Question 6
Why can raster values change when a DEM is reprojected using gdalwarp?
 * Options:
   * A (1st) — Because GeoTIFF files force value changes.
   * B (2nd) — Because reprojection only renames the coordinate system.
   * C (3rd) — Because the raster grid is rebuilt and values are resampled.
   * D (4th) — Because GDAL randomly modifies pixel values.
 * Correct Answer: C (3rd option) — Because the raster grid is rebuilt and values are resampled.
 * Explanation: Reprojecting warps pixels onto a new output grid whose cell centers do not align 1-to-1 with the original cells, requiring interpolation/resampling (e.g., bilinear or cubic) to compute new pixel values.

-------------
### Question 7
A teammate argues that converting a GeoTIFF to a COG is unnecessary because it opens quickly locally. What is the best explanation for why COG structure still matters?
 * Options:
   * A (1st) — Local performance always matches cloud performance.
   * B (2nd) — Cloud performance depends on how data is internally structured.
   * C (3rd) — GeoTIFFs are automatically optimized when uploaded.
   * D (4th) — File extensions determine load speed.
 * Correct Answer: B (2nd option) — Cloud performance depends on how data is internally structured.
 * Explanation: Local disks read files with negligible latency, whereas cloud object storage relies on internal tiling, header layout, and overviews so clients can fetch only the needed byte ranges via HTTP GET range requests without downloading the entire file.

-------------
### Question 8
Why must you verify the reprojected DEM before converting it to a COG?
 * Options:
   * A (1st) — Because cloud optimization should not correct spatial problems.
   * B (2nd) — Because COGs only support projected CRSs.
   * C (3rd) — Because gdal_translate can fix projection errors.
   * D (4th) — Because validation tools require reprojection first.
 * Correct Answer: A (1st option) — Because cloud optimization should not correct spatial problems.
 * Explanation: Converting to a COG only reorganizes internal file layout (tiling, overviews, and compression) for efficient cloud delivery; any CRS, extent, or resampling flaws must be fixed during the reprojection step beforehand.

-------------
### Question 9
Why are overviews essential for good cloud performance?
 * Options:
   * A (1st) — They allow fast access at smaller zoom levels.
   * B (2nd) — They reduce the need for compression.
   * C (3rd) — They replace the need for tiling.
   * D (4th) — They ensure lossless storage.
 * Correct Answer: A (1st option) — They allow fast access at smaller zoom levels.
 * Explanation: Overviews store pre-downsampled lower-resolution pyramids inside the file, allowing zoomed-out map views to read small overview tiles instead of downloading and downsampling full-resolution pixels.

-------------
### Question 10
Why is validating a Cloud-Optimized GeoTIFF an important final step?
 * Options:
   * A (1st) — Validation rewrites the file for better performance.
   * B (2nd) — Validation improves compression efficiency.
   * C (3rd) — Validation confirms the raster uses a cloud-friendly CRS.
   * D (4th) — Validation ensures the internal structure supports partial reads.
 * Correct Answer: D (4th option) — Validation ensures the internal structure supports partial reads.
 * Explanation: Running a COG validator (such as rio cogeo validate or validate_cloud_optimized_geotiff.py) verifies that IFD headers, internal tiles, and overviews are ordered properly to support efficient HTTP range-based partial reads.
Quick Answer Key
| Q# | Option Letter & Position | Correct Answer |
|---|---|---|
| Q1 | A (1st) | Inspection validates assumptions before errors propagate. |
| Q2 | A (1st) | It affects analytical accuracy and may change during reprojection. |
| Q3 | A (1st) | Assign or investigate the correct CRS. |
| Q4 | B (2nd) | Choosing a projection based on accuracy, scale, and intended downstream use. |
| Q5 | B (2nd) | They can alter terrain characteristics and derived analyses. |
| Q6 | C (3rd) | Because the raster grid is rebuilt and values are resampled. |
| Q7 | B (2nd) | Cloud performance depends on how data is internally structured. |
| Q8 | A (1st) | Because cloud optimization should not correct spatial problems. |
| Q9 | A (1st) | They allow fast access at smaller zoom levels. |
| Q10 | D (4th) | Validation ensures the internal structure supports partial reads. |

Compact Sequence: 1: A | 2: A | 3: A | 4: B | 5: B | 6: C | 7: B | 8: A | 9: A | 10: D
