# Required packages:
# install.packages(c(
#   "tidyverse", "plotly", "gganimate", "gifski", "gapminder"
# ))

library(tidyverse)
library(plotly)
library(gganimate)
library(gapminder)

theme_set(theme_minimal(base_size = 11))


# ---------------------------------------------------------------------------
# Figure 1: Stacked Barchart with `ggplotly()` Interactivity (`dplyr::starwars`)
# ---------------------------------------------------------------------------
top_homeworlds <- starwars %>%
  filter(!is.na(homeworld)) %>%
  count(homeworld, sort = TRUE) %>%
  slice_head(n = 8) %>%
  pull(homeworld)

p1_starwars_data <- starwars %>%
  filter(homeworld %in% top_homeworlds) %>%
  mutate(
    homeworld = fct_infreq(homeworld) %>% fct_rev(),
    gender_clean = replace_na(str_to_title(gender), "Unspecified")
  ) %>%
  count(homeworld, gender_clean, name = "n")

p1_gg <- ggplot(
  p1_starwars_data,
  aes(
    x = homeworld,
    y = n,
    fill = gender_clean,
    text = paste0(
      "Homeworld: ", homeworld,
      "<br>Gender: ", gender_clean,
      "<br>Characters: ", n
    )
  )
) +
  geom_col(position = "stack") +
  coord_flip() +
  scale_fill_viridis_d(option = "D", end = 0.9, name = "Gender") +
  labs(
    title = "Star Wars Characters by Top 8 Homeworlds and Gender",
    x = "Homeworld",
    y = "Number of Characters"
  ) +
  theme(plot.title = element_text(face = "bold"))

p1_interactive <- ggplotly(p1_gg, tooltip = "text")
p1_interactive


# ---------------------------------------------------------------------------
# Figure 2: Sunburst Plot via `plotly::plot_ly(type = "sunburst")` (`msleep`)
# ---------------------------------------------------------------------------
msleep_clean <- msleep %>%
  filter(!is.na(sleep_total), sleep_total > 0) %>%
  mutate(
    vore_label = str_to_title(replace_na(vore, "unknown")),
    order_label = str_to_title(replace_na(order, "unknown"))
  )

# Build hierarchical nodes: Root -> Vore -> Order -> Species Name
root_node <- tibble(
  ids = "All Mammals",
  labels = "All Mammals",
  parents = "",
  values = sum(msleep_clean$sleep_total)
)

vore_nodes <- msleep_clean %>%
  group_by(vore_label) %>%
  summarise(values = sum(sleep_total), .groups = "drop") %>%
  transmute(
    ids = paste0("vore_", vore_label),
    labels = vore_label,
    parents = "All Mammals",
    values = values
  )

order_nodes <- msleep_clean %>%
  group_by(vore_label, order_label) %>%
  summarise(values = sum(sleep_total), .groups = "drop") %>%
  transmute(
    ids = paste0("order_", vore_label, "_", order_label),
    labels = order_label,
    parents = paste0("vore_", vore_label),
    values = values
  )

species_nodes <- msleep_clean %>%
  group_by(vore_label, order_label, name) %>%
  summarise(values = sum(sleep_total), .groups = "drop") %>%
  transmute(
    ids = paste0("sp_", vore_label, "_", order_label, "_", name),
    labels = name,
    parents = paste0("order_", vore_label, "_", order_label),
    values = values
  )

sunburst_df <- bind_rows(root_node, vore_nodes, order_nodes, species_nodes)

p2_sunburst <- plot_ly(
  data = sunburst_df,
  ids = ~ids,
  labels = ~labels,
  parents = ~parents,
  values = ~values,
  type = "sunburst",
  branchvalues = "total",
  hovertemplate = "<b>%{label}</b><br>Total Sleep (hrs): %{value:.1f}<extra></extra>"
) %>%
  layout(
    title = list(text = "Mammal Sleep Hierarchy by Diet (`vore`), Order, and Species")
  )

p2_sunburst


# ---------------------------------------------------------------------------
# Figure 3: Animated Scatterplot via `ggplot2` `frame` + `ggplotly()` (`txhousing`)
# ---------------------------------------------------------------------------
major_tx_cities <- c("Houston", "Austin", "Dallas", "San Antonio", "Fort Worth")

p3_tx_annual <- txhousing %>%
  filter(city %in% major_tx_cities, !is.na(median), !is.na(sales)) %>%
  group_by(city, year) %>%
  summarise(
    avg_median_price = mean(median, na.rm = TRUE),
    total_sales = sum(sales, na.rm = TRUE),
    .groups = "drop"
  )

p3_gg_anim <- ggplot(
  p3_tx_annual,
  aes(
    x = total_sales,
    y = avg_median_price,
    color = city,
    frame = year,
    ids = city,
    text = paste0(
      "City: ", city,
      "<br>Year: ", year,
      "<br>Annual Sales: ", scales::comma(total_sales),
      "<br>Avg Median Price: $", scales::comma(round(avg_median_price))
    )
  )
) +
  geom_point(size = 4, alpha = 0.85) +
  scale_color_viridis_d(option = "C", end = 0.9, name = "Metro City") +
  scale_x_continuous(labels = scales::comma) +
  scale_y_continuous(labels = scales::dollar) +
  labs(
    title = "Texas Housing Market: Annual Sales vs. Median Price",
    x = "Total Annual Home Sales",
    y = "Average Monthly Median Price (USD)"
  ) +
  theme(plot.title = element_text(face = "bold"))

p3_plotly_anim <- ggplotly(p3_gg_anim, tooltip = "text") %>%
  animation_opts(frame = 650, transition = 350, redraw = FALSE) %>%
  animation_slider(currentvalue = list(prefix = "Year: "))

p3_plotly_anim


# ---------------------------------------------------------------------------
# Figure 4: Animated Trajectory via `gganimate()` (`gapminder`)
# ---------------------------------------------------------------------------
p4_gapminder_gg <- ggplot(
  gapminder,
  aes(
    x = gdpPercap,
    y = lifeExp,
    size = pop,
    color = continent
  )
) +
  geom_point(alpha = 0.8) +
  scale_x_log10(labels = scales::dollar) +
  scale_color_viridis_d(option = "D", end = 0.9, name = "Continent") +
  scale_size_continuous(
    range = c(2, 16),
    labels = scales::comma,
    name = "Population"
  ) +
  labs(
    title = "Life Expectancy vs. GDP per Capita ({round(frame_time)})",
    x = "GDP per Capita (USD, log scale)",
    y = "Life Expectancy (years)"
  ) +
  theme(plot.title = element_text(face = "bold")) +
  transition_time(year) +
  ease_aes("cubic-in-out")

p4_gganim <- animate(
  p4_gapminder_gg,
  nframes = 120,
  fps = 12,
  width = 800,
  height = 500,
  renderer = gifski_renderer()
)

p4_gganim
