Here is a complete, runnable R script generating all four agreed figures using `tidyverse`, `GGally`, `ggalluvial`, `faraway`, and `packcircles`.

```r
# Required packages:
# install.packages(c(
#   "tidyverse", "GGally", "ggalluvial", "faraway", "packcircles", "palmerpenguins"
# ))

library(tidyverse)
library(GGally)
library(ggalluvial)
library(faraway)
library(packcircles)

# Resolve `penguins` across base `datasets` (R 4.5+) and `palmerpenguins`
penguins_df <- if (exists("penguins", envir = asNamespace("datasets"))) {
  datasets::penguins
} else {
  palmerpenguins::penguins
}

# Set a clean base theme
theme_set(theme_minimal(base_size = 11))


# ---------------------------------------------------------------------------
# Figure 1: Scatterplot Matrix (`penguins`)
# ---------------------------------------------------------------------------
p1_data <- penguins_df %>%
  select(species, bill_length_mm, bill_depth_mm, flipper_length_mm, body_mass_g) %>%
  drop_na()

p1_scatter_matrix <- ggpairs(
  p1_data,
  columns = 2:5,
  mapping = aes(color = species, fill = species, alpha = 0.75),
  upper = list(continuous = wrap("cor", size = 3.2)),
  lower = list(continuous = wrap("points", size = 1.2, alpha = 0.65)),
  diag  = list(continuous = wrap("densityDiag", alpha = 0.55))
) +
  scale_color_viridis_d(option = "D", end = 0.9) +
  scale_fill_viridis_d(option = "D", end = 0.9) +
  labs(
    title = "Palmer Penguins: Pairwise Measurements by Species",
    subtitle = "Correlations (upper), scatterplots (lower), and density distributions (diagonal)"
  ) +
  theme(
    plot.title = element_text(face = "bold"),
    legend.position = "bottom"
  )

print(p1_scatter_matrix)


# ---------------------------------------------------------------------------
# Figure 2: Alluvial Plot (`ggplot2::diamonds`)
# ---------------------------------------------------------------------------
p2_data <- diamonds %>%
  count(cut, color, clarity, name = "n")

p2_alluvial <- ggplot(
  p2_data,
  aes(y = n, axis1 = cut, axis2 = color, axis3 = clarity)
) +
  geom_alluvium(aes(fill = cut), width = 1 / 12, alpha = 0.8, knot.pos = 0.4) +
  geom_stratum(width = 1 / 8, fill = "grey95", color = "grey30") +
  geom_text(stat = "stratum", aes(label = after_stat(stratum)), size = 2.8) +
  scale_x_discrete(
    limits = c("Cut", "Color", "Clarity"),
    expand = c(0.08, 0.08)
  ) +
  scale_fill_viridis_d(option = "C", end = 0.9) +
  scale_y_continuous(labels = scales::comma) +
  labs(
    title = "Diamonds Flow Across Cut, Color, and Clarity",
    subtitle = "Strata and alluvia weighted by diamond count (n)",
    x = NULL,
    y = "Number of Diamonds",
    fill = "Cut"
  ) +
  theme(
    plot.title = element_text(face = "bold"),
    panel.grid.major.x = element_blank()
  )

print(p2_alluvial)


# ---------------------------------------------------------------------------
# Figure 3: Correlation Plot (`faraway::cheddar`)
# ---------------------------------------------------------------------------
data(cheddar, package = "faraway")

corr_mat <- cheddar %>%
  select(taste, Acetic, H2S, Lactic) %>%
  cor(use = "complete.obs")

corr_long <- corr_mat %>%
  as.data.frame() %>%
  rownames_to_column(var = "var1") %>%
  pivot_longer(cols = -var1, names_to = "var2", values_to = "r") %>%
  mutate(
    var1 = factor(var1, levels = c("taste", "Acetic", "H2S", "Lactic")),
    var2 = factor(var2, levels = rev(c("taste", "Acetic", "H2S", "Lactic")))
  )

p3_corr_plot <- ggplot(corr_long, aes(x = var1, y = var2)) +
  geom_tile(fill = "white", color = "grey85") +
  geom_point(
    aes(size = abs(r), color = r),
    alpha = 0.95
  ) +
  geom_text(
    aes(label = sprintf("%.2f", r)),
    size = 3.2,
    color = "grey15",
    vjust = -1.35
  ) +
  scale_color_distiller(
    palette = "RdBu",
    direction = 1,
    limits = c(-1, 1),
    name = "Pearson r"
  ) +
  scale_size_continuous(
    range = c(3, 14),
    limits = c(0, 1),
    guide = "none"
  ) +
  coord_fixed() +
  labs(
    title = "Cheddar Cheese: Pairwise Correlations Among Taste and Chemistry",
    subtitle = "Circle area encodes |r|; color encodes signed correlation",
    x = NULL,
    y = NULL
  ) +
  theme(
    plot.title = element_text(face = "bold"),
    panel.grid = element_blank()
  )

print(p3_corr_plot)


# ---------------------------------------------------------------------------
# Figure 4: Packed Circle Plot (`ggplot2::midwest`)
# ---------------------------------------------------------------------------
p4_counties <- midwest %>%
  filter(!is.na(poptotal), poptotal > 0) %>%
  mutate(circle_id = row_number())

packing <- circleProgressiveLayout(p4_counties$poptotal, sizetype = "area")
packing_df <- circleLayoutVertices(packing, npoints = 50) %>%
  left_join(
    p4_counties %>% select(circle_id, county, state, poptotal),
    by = c("id" = "circle_id")
  )

# Label top 12 largest counties by population to keep text readable
top_labels <- p4_counties %>%
  slice_max(order_by = poptotal, n = 12) %>%
  bind_cols(packing[slice_max(order_by = p4_counties$poptotal, n = 12, with_ties = FALSE)$circle_id, ])

p4_packed_circles <- ggplot() +
  geom_polygon(
    data = packing_df,
    aes(x = x, y = y, group = id, fill = state),
    color = "white",
    linewidth = 0.25,
    alpha = 0.88
  ) +
  geom_text(
    data = top_labels,
    aes(x = x, y = y, label = str_to_title(county)),
    size = 2.6,
    fontface = "bold",
    color = "grey10"
  ) +
  scale_fill_viridis_d(option = "H", end = 0.92, name = "State") +
  coord_equal() +
  theme_void() +
  labs(
    title = "US Midwest Counties by Total Population",
    subtitle = "Circle area proportional to county poptotal; top 12 counties labeled"
  ) +
  theme(
    plot.title = element_text(face = "bold", hjust = 0.5),
    plot.subtitle = element_text(hjust = 0.5),
    legend.position = "bottom"
  )

print(p4_packed_circles)
