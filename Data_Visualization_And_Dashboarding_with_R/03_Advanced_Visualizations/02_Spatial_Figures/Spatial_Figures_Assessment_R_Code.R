# Required packages:
# install.packages(c("sf", "tidyverse", "maps", "viridis"))

library(sf)
library(tidyverse)
library(maps)

theme_set(theme_minimal(base_size = 11))

# Helper: build Midwest county & state sf polygons joined to `ggplot2::midwest`
midwest_states <- c("illinois", "indiana", "michigan", "ohio", "wisconsin")

counties_sf <- map("county", regions = midwest_states, plot = FALSE, fill = TRUE) %>%
  st_as_sf() %>%
  separate(ID, into = c("state_full", "county_key"), sep = ",", extra = "merge", fill = "right") %>%
  mutate(
    state_full = str_to_lower(str_trim(state_full)),
    county_key = str_to_lower(str_trim(county_key))
  )

states_sf <- map("state", regions = midwest_states, plot = FALSE, fill = TRUE) %>%
  st_as_sf() %>%
  st_transform(crs = 5070)

midwest_sf <- midwest %>%
  mutate(
    state_full = str_to_lower(str_trim(state)),
    county_key = str_to_lower(str_trim(county))
  ) %>%
  left_join(counties_sf, by = c("state_full", "county_key")) %>%
  st_as_sf() %>%
  st_transform(crs = 5070)


# ---------------------------------------------------------------------------
# Figure 1: Choropleth Map (`midwest` + `sf` polygons)
# ---------------------------------------------------------------------------
p1_choropleth <- ggplot(midwest_sf) +
  geom_sf(aes(fill = percbelowpoverty), color = "white", linewidth = 0.15) +
  geom_sf(data = states_sf, fill = NA, color = "grey25", linewidth = 0.55) +
  scale_fill_viridis_c(option = "C", name = "Below Poverty\n(%)") +
  labs(
    title = "Midwest County Poverty Rates",
    subtitle = "Percentage of county residents below poverty line (EPSG:5070)",
    caption = "Source: ggplot2::midwest & maps county boundaries"
  ) +
  theme(
    plot.title = element_text(face = "bold"),
    panel.grid = element_line(color = "grey92")
  )

print(p1_choropleth)


# ---------------------------------------------------------------------------
# Figure 2: Bubbleplot / Proportional Symbol Map (`midwest` centroids)
# ---------------------------------------------------------------------------
midwest_centroids <- midwest_sf %>%
  st_centroid(of_largest_polygon = TRUE)

p2_bubbleplot <- ggplot() +
  geom_sf(data = midwest_sf, fill = "grey97", color = "grey75", linewidth = 0.2) +
  geom_sf(data = states_sf, fill = NA, color = "grey30", linewidth = 0.5) +
  geom_sf(
    data = midwest_centroids,
    aes(size = poptotal, fill = state),
    shape = 21,
    color = "grey15",
    alpha = 0.78,
    stroke = 0.3
  ) +
  scale_fill_viridis_d(option = "D", end = 0.9, name = "State") +
  scale_size_area(
    max_size = 14,
    labels = scales::comma,
    name = "Total Population"
  ) +
  labs(
    title = "Midwest County Population Scale",
    subtitle = "Bubble area proportional to county total population at polygon centroids",
    caption = "Source: ggplot2::midwest"
  ) +
  theme(
    plot.title = element_text(face = "bold"),
    panel.grid = element_line(color = "grey92")
  )

print(p2_bubbleplot)


# ---------------------------------------------------------------------------
# Figure 3: Choropleth Map (`sf` North Carolina SIDS dataset)
# ---------------------------------------------------------------------------
nc_sf <- st_read(system.file("shape/nc.shp", package = "sf"), quiet = TRUE) %>%
  st_transform(crs = 2264) %>%
  mutate(sids_rate_74 = (SID74 / BIR74) * 1000)

p3_nc_choropleth <- ggplot(nc_sf) +
  geom_sf(aes(fill = sids_rate_74), color = "white", linewidth = 0.2) +
  scale_fill_viridis_c(option = "D", name = "Rate per 1,000\nBirths (1974)") +
  labs(
    title = "North Carolina County SIDS Rate (1974)",
    subtitle = "SID74 relative to BIR74 per 1,000 births (NC State Plane ft, EPSG:2264)",
    caption = "Source: sf package sample dataset (shape/nc.shp)"
  ) +
  theme(
    plot.title = element_text(face = "bold"),
    panel.grid = element_line(color = "grey92")
  )

print(p3_nc_choropleth)


# ---------------------------------------------------------------------------
# Figure 4: Bubbleplot of US Cities Over Midwest Polygons
# ---------------------------------------------------------------------------
us_cities_sf <- maps::us.cities %>%
  as_tibble() %>%
  filter(country.etc %in% c("IL", "IN", "MI", "OH", "WI")) %>%
  st_as_sf(coords = c("long", "lat"), crs = 4326) %>%
  st_transform(crs = 5070)

p4_city_bubbles <- ggplot() +
  geom_sf(data = states_sf, fill = "grey96", color = "grey40", linewidth = 0.45) +
  geom_sf(
    data = us_cities_sf,
    aes(size = pop, color = country.etc),
    alpha = 0.72
  ) +
  scale_color_viridis_d(option = "H", end = 0.92, name = "State") +
  scale_size_area(
    max_size = 13,
    labels = scales::comma,
    name = "City Population"
  ) +
  labs(
    title = "Major Midwest Cities by Population",
    subtitle = "Point symbols scaled by city population over Midwest state boundaries",
    caption = "Source: maps::us.cities & maps state boundaries"
  ) +
  theme(
    plot.title = element_text(face = "bold"),
    panel.grid = element_line(color = "grey92")
  )

print(p4_city_bubbles)
