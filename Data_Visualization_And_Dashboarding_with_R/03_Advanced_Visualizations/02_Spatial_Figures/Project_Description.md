### Figure 1: Midwest County Poverty Rates (Choropleth Map)

* **Dataset:** `ggplot2::midwest` joined to US county polygons from `maps`, projected to Albers Equal Area (`EPSG:5070`) as an `sf` object.
* **Key Variables:** `percbelowpoverty` (county poverty percentage fill), `state` (state boundary overlays), and county polygon geometry.
* **Plot Type:** Choropleth map (`geom_sf()`).
* **Objective:** Compare relative poverty rates across counties in Illinois, Indiana, Michigan, Ohio, and Wisconsin, using continuous shading on normalized percentages rather than raw counts.

### Figure 2: Midwest County Population Scale (Bubbleplot)

* **Dataset:** `ggplot2::midwest` county polygon centroids derived via `sf::st_centroid()`, layered over county and state polygons (`EPSG:5070`).
* **Key Variables:** `poptotal` (circle area via `scale_size_area()`), `state` (circle fill color), and centroid point geometry.
* **Plot Type:** Proportional symbol map / bubbleplot (`geom_sf()`).
* **Objective:** Show population concentration across counties and metropolitan centers without letting large rural county polygons distort visual magnitude.

### Figure 3: North Carolina County SIDS Rate, 1974 (Choropleth Map)

* **Dataset:** Built-in `sf` sample dataset (`shape/nc.shp`), reprojected to North Carolina State Plane feet (`EPSG:2264`).
* **Key Variables:** Derived `sids_rate_74` (`(SID74 / BIR74) * 1000`, births rate fill) and county polygon geometry.
* **Plot Type:** Choropleth map (`geom_sf()`).
* **Objective:** Map standardized birth-related incidence rates across North Carolina counties after loading a native shapefile and transforming its coordinate reference system.

### Figure 4: Major Midwest Cities by Population (Bubbleplot)

* **Dataset:** `maps::us.cities` filtered to `IL`, `IN`, `MI`, `OH`, and `WI` (`EPSG:4326` converted to `EPSG:5070`), plotted over Midwest state boundaries.
* **Key Variables:** `pop` (circle area via `scale_size_area()`), `country.etc` (state color), and city point coordinates.
* **Plot Type:** Point bubbleplot over polygon boundaries (`geom_sf()`).
* **Objective:** Highlight population magnitudes at specific municipal locations against regional state borders.
