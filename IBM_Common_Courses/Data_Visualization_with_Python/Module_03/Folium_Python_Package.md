## Folium

**Folium** is an open-source Python library used for visualizing geospatial data by generating interactive, customizable maps. It bridges Python's data analysis ecosystem (such as Pandas DataFrames) with **Leaflet.js**, a popular JavaScript mapping library, allowing you to render rich maps directly in Jupyter Notebooks or export them as standalone HTML files.

### Key Features

* **Interactive Base Maps:** Initializes pan-and-zoom maps centered on specific latitude and longitude coordinates (`folium.Map(location=[lat, lon], zoom_start=...)`) using **OpenStreetMap** tiles by default, alongside support for custom map styles.


* **Markers & Overlays:** Lets you pinpoint locations and add context using `Marker`, `CircleMarker`, popups, tooltips, and `PolyLine` overlays.


* **Plugins & Clustering:** Includes built-in plugins like `MarkerCluster` to cleanly group dense or overlapping coordinate pins into expandable clusters.


* **Choropleth Maps:** Combines tabular statistical data with **GeoJSON** boundary files (`folium.Choropleth`) to shade geographic regions—such as countries, states, or counties—in proportion to a variable.



### Quick Example

```python
import folium

# Create a map centered on London with an initial zoom level of 12
m = folium.Map(location=[51.5074, -0.1278], zoom_start=12)

# Add an interactive marker with a popup
folium.Marker(
    location=[51.5074, -0.1278],
    popup="London, UK",
    tooltip="Click for info"
).add_to(m)

# Display in Jupyter or save to HTML
m.save("map.html")

```
