### Alluvial Plots

An **alluvial plot** is a flow diagram designed to visualize changes in composition and group membership across multiple categorical stages or dimensions (such as sequential time points, survey questions, or classification tiers). Horizontal or vertical blocks (**strata**) represent categories within each dimension, while curved bands (**alluvia**) connect those categories across stages. The thickness of each band is proportional to the count or weight of observations following that exact path.

### Purpose

* **Tracking Multi-Stage Flows:** Reveals how observations split, merge, or remain consistent as they move from one categorical variable to the next.
* **Highlighting Dominant Pathways:** Makes the largest cohorts immediately visible while still preserving smaller transitional paths.
* **Comparing Proportions Across Dimensions:** Allows quick visual comparison of category sizes within each stage alongside the relationships between adjacent stages.

### The `ggalluvial` R Package

**`ggalluvial`** is an extension for `ggplot2` created by Jason Cory Brunson that implements alluvial diagrams within the standard layered grammar of graphics.

* **Native `ggplot2` Integration:** Works seamlessly with familiar `ggplot2` aesthetics (`fill`, `alpha`, `color`), scales, themes, and faceting.
* **Core Geometric Layers:** Provides specialized layers including `geom_alluvium()` (for continuous ribbons spanning all axes), `geom_flow()` (for segment-by-segment connections between adjacent axes), and `geom_stratum()` (for the stacked category blocks at each axis).
* **Flexible Data Input:** Accepts both wide-format data (where each axis is a separate column, as in the `diamonds` example) and long-format longitudinal data (using `x`, `stratum`, and `alluvium` mappings).
