### 1. `penguins` (`palmerpenguins` / base `datasets`)

* **Overview:** Morphometric measurements for 344 adult penguins recorded across three islands in the Palmer Archipelago, Antarctica.
* **Key Variables:** Categorical attributes (`species`—Adélie, Chinstrap, Gentoo—`island`, `sex`, and `year`) alongside four continuous body measurements (`bill_length_mm`, `bill_depth_mm`, `flipper_length_mm`, and `body_mass_g`).
* **Project Role:** Used in the **scatterplot matrix** to inspect pairwise correlations, variable distributions, and species cluster separation.

### 2. `cheddar` (`faraway`)

* **Overview:** Sensory evaluation and chemical composition measurements from 30 samples of mature cheddar cheese.
* **Key Variables:** Subjective `taste` score and three log-transformed chemical concentrations (`Acetic`, `H2S`, and `Lactic`).
* **Project Role:** Used in the **correlation plot** to show the direction and strength of linear relationships between chemical compounds and overall cheese taste.

### 3. `diamonds` (`ggplot2`)

* **Overview:** Prices and quality attributes for 53,940 round-cut diamonds.
* **Key Variables:** Ordered categorical quality grades (`cut`, `color`, and `clarity`), physical dimensions (`carat`, `depth`, `table`, `x`, `y`, `z`), and `price` (USD).
* **Project Role:** Aggregated by `cut`, `color`, and `clarity` in the **alluvial plot** to trace volume flows across quality tiers.

### 4. `midwest` (`ggplot2`)

* **Overview:** Demographic, economic, and educational statistics for 437 counties across five US Midwest states (`IL`, `IN`, `MI`, `OH`, and `WI`).
* **Key Variables:** County and state identifiers, total population (`poptotal`), population density (`popdensity`), poverty percentage (`percbelowpoverty`), and college-educated percentage (`percollege`).
* **Project Role:** Used in the **packed circle plot** (comparing county total populations by circle area), the **Midwest county choropleth** (mapping poverty rates), and the **Midwest centroid bubbleplot** (mapping county population totals over state boundaries).

### 5. `nc` (`sf` sample shapefile: `shape/nc.shp`)

* **Overview:** Spatial polygon boundary dataset covering all 100 counties in North Carolina along with historical birth and Sudden Infant Death Syndrome (SIDS) counts.
* **Key Variables:** County polygon geometry (`MULTIPOLYGON`), county names, live births (`BIR74`, `BIR79`), and SIDS counts (`SID74`, `SID79`).
* **Project Role:** Used in the **North Carolina choropleth map** to map standardized 1974 SIDS incidence rates per 1,000 births after coordinate reference system reprojection.

### 6. `us.cities` (`maps`)

* **Overview:** Geographic coordinates and population counts for US municipalities with populations above roughly 40,000 (plus state capitals).
* **Key Variables:** City `name`, state abbreviation (`country.etc`), population (`pop`), latitude (`lat`), longitude (`long`), and capital status (`capital`).
* **Project Role:** Filtered to Midwest states and converted to `sf` point geometry for the **major Midwest cities bubbleplot** layered over state boundaries.

### 7. `starwars` (`dplyr`)

* **Overview:** Character attributes compiled from the Star Wars API (SWAPI) covering 87 characters across the film franchise.
* **Key Variables:** Character `name`, physical traits (`height`, `mass`, `hair_color`, `eye_color`), demographic categories (`sex`, `gender`, `homeworld`, `species`), and nested list-columns (`films`, `vehicles`, `starships`).
* **Project Role:** Aggregated across top homeworlds and gender categories in the **interactive `ggplotly()` stacked barchart**.

### 8. `msleep` (`ggplot2`)

* **Overview:** Sleep duration, brain/body weights, and ecological classifications for 83 mammal species.
* **Key Variables:** Species `name`, taxonomy (`genus`, `order`), dietary classification (`vore`—carnivore, herbivore, insectivore, omnivore), conservation status, sleep totals (`sleep_total`, `sleep_rem`, `sleep_cycle`), and body/brain weights (`bodywt`, `brainwt`).
* **Project Role:** Structured into a four-level hierarchy (`All Mammals` $\rightarrow$ `vore` $\rightarrow$ `order` $\rightarrow$ `name`) weighted by `sleep_total` for the **interactive `plotly` sunburst plot**.

### 9. `txhousing` (`ggplot2`)

* **Overview:** Monthly housing market indicators for 46 Texas cities and metro areas spanning 2000 to 2015, sourced from the Real Estate Center at Texas A&M University.
* **Key Variables:** `city`, `year`, `month`, transaction count (`sales`), total dollar `volume`, `median` sale price, active `listings`, and months of `inventory`.
* **Project Role:** Summarized annually across five major Texas metro areas to drive the **frame-animated `ggplotly()` scatterplot** of sales volume versus median home price.

### 10. `gapminder` (`gapminder`)

* **Overview:** Country-level socioeconomic and demographic panel data covering 142 countries at five-year intervals from 1952 to 2007.
* **Key Variables:** `country`, `continent`, `year`, life expectancy at birth (`lifeExp`), total population (`pop`), and inflation-adjusted GDP per capita (`gdpPercap`).
* **Project Role:** Used in the **`gganimate()` trajectory bubble chart** showing how life expectancy, per-capita income, and population evolve across continents over time.
