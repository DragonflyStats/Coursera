## 1. Stacked Barchart with `ggplotly()` Interactivity (`starwars`)

This component builds an interactive horizontal stacked barchart from `dplyr::starwars` using `ggplot2` and converts it into an HTML widget via `plotly::ggplotly()`.

* **Data Preparation:** Filters out rows with missing `homeworld` values, selects the eight most frequent homeworlds, converts `homeworld` into an ordered factor (`fct_infreq()` reversed with `fct_rev()`) so the largest origin sits cleanly at the top after flipping axes, normalizes `gender` labels (`Unspecified` for missing values), and aggregates character counts (`n`).
* **Visual & Interactive Design:** Uses `geom_col(position = "stack")` with `coord_flip()` and a `viridis` discrete fill palette. Custom `text` strings encode the exact homeworld, gender category, and character count, while `ggplotly(p1_gg, tooltip = "text")` suppresses default aesthetic clutter and provides hover inspection plus legend-click series toggling.
* **Analytical Purpose:** Compares both total character counts across major `starwars` homeworlds and gender composition within each origin without forcing the reader to scan tiny labels on a static chart.

---

## 2. Sunburst Plot via `plotly::plot_ly(type = "sunburst")` (`msleep`)

Because `ggplotly()` does not render sunburst charts natively, this component constructs a hierarchical node table from `ggplot2::msleep` and passes it directly to `plotly::plot_ly(type = "sunburst")`.

* **Hierarchy Construction:** Filters to records with positive `sleep_total` hours and cleans missing `vore` and `order` values to `"Unknown"`. Four node tiers are stacked into a single data frame using unique `ids`, human-readable `labels`, explicit `parents`, and summed `sleep_total` `values`:
1. Root node: `All Mammals` (`parents = ""`)
2. Diet tier: `vore_label` (`parents = "All Mammals"`)
3. Taxonomic order tier: `order_label` (`parents = "vore_label"`)
4. Species tier: `name` (`parents = "order_label"`)


* **Visual & Interactive Design:** Sets `branchvalues = "total"` so each parent ring represents the exact sum of its child sectors rather than an independent total, and uses a formatted `hovertemplate` displaying total sleep hours. Clicking any inner sector zooms into that branch, while clicking the center zooms back out.
* **Analytical Purpose:** Visualizes part-to-whole sleep time across nested biological categories (`vore` $\rightarrow$ `order` $\rightarrow$ `name`), revealing which dietary guilds and orders account for the largest cumulative sleep hours.

---

## 3. Animated Scatterplot via `ggplot2` `frame` + `ggplotly()` (`txhousing`)

This component turns `ggplot2::txhousing` into a frame-animated interactive scatterplot inside `plotly` by pairing a `frame` aesthetic on `year` with `ggplotly()`.

* **Data Preparation:** Restricts `txhousing` to five major Texas metro markets (`Houston`, `Austin`, `Dallas`, `San Antonio`, and `Fort Worth`), drops rows missing `median` price or `sales`, and aggregates monthly entries by `city` and `year` into annual total home sales (`sum(sales)`) and average monthly median sale price (`mean(median)`).
* **Visual & Interactive Design:** Maps `total_sales` to the x-axis, `avg_median_price` to the y-axis, `color` to `city` (`viridis` discrete palette), `frame` to `year`, and `ids` to `city` so `plotly` tracks individual cities smoothly across frames. `animation_opts()` and `animation_slider()` add play/pause playback, frame timing, and a year scrubber alongside hover tooltips showing exact annual figures.
* **Analytical Purpose:** Tracks how housing transaction volume and price levels shift year over year across major metro areas while allowing interactive pause, scrubber inspection, and per-city hover readouts.

---

## 4. Animated Trajectory via `gganimate()` (`gapminder`)

This component uses `gganimate` to render a smooth time-series bubble chart over `gapminder::gapminder`.

* **Data Preparation & Mapping:** Plots `gdpPercap` on a log10 dollar scale against `lifeExp` (years), with point size scaled by `pop` (`scale_size_continuous()`) and color mapped by `continent` (`viridis` discrete palette).
* **Animation Mechanics:** Adds `transition_time(year)` and `ease_aes("cubic-in-out")` to interpolate positions smoothly between recorded census/survey years, embeds `{round(frame_time)}` into the plot title so the active year updates dynamically on every frame, and renders the output via `animate(..., renderer = gifski_renderer())`.
* **Analytical Purpose:** Illustrates long-term global shifts in economic output per capita, life expectancy, and population scale across continents over time in a standalone animated graphic.
