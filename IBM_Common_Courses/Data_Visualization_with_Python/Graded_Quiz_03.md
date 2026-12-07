Here are the correct answers, option orderings, and brief explanations for all 10 Seaborn and Folium questions:

---

### **Question 1**

**True or False. Seaborn is based on Matplotlib.**

* **Options:**
* **A** *(1st)* — True
* **B** *(2nd)* — False


* **Correct Answer:** **A *(1st option)* — True**
* **Explanation:** Seaborn is a high-level statistical data visualization library built directly on top of Matplotlib, providing cleaner default themes and simplified syntax for statistical graphics.

---

### **Question 2**

**True or False. The default map style in Folium is the Open Street Map.**

* **Options:**
* **A** *(1st)* — False
* **B** *(2nd)* — True


* **Correct Answer:** **B *(2nd option)* — True**
* **Explanation:** Calling `folium.Map()` without specifying a `tiles` argument initializes an interactive Leaflet map using **OpenStreetMap** tiles by default.

---

### **Question 3**

**The code for setting the initial zoom level in Folium is `zoom_start=parameter`.**

* **Options:**
* **A** *(1st)* — False
* **B** *(2nd)* — True


* **Correct Answer:** **B *(2nd option)* — True**
* **Explanation:** In `folium.Map(location=[lat, lon], zoom_start=...)`, the `zoom_start` keyword argument sets the initial map magnification level.

---

### **Question 4**

**True or False. The ‘location’ parameter specifies the latitude and longitude coordinates of the map’s center point.**

* **Options:**
* **A** *(1st)* — True
* **B** *(2nd)* — False


* **Correct Answer:** **A *(1st option)* — True**
* **Explanation:** Passing `location=[latitude, longitude]` centers the Folium map viewport at those exact geographic coordinates upon rendering.

---

### **Question 5**

**True or False. Markers represent specific locations or points of interest, providing additional information when clicked.**

* **Options:**
* **A** *(1st)* — True
* **B** *(2nd)* — False


* **Correct Answer:** **A *(1st option)* — True**
* **Explanation:** `folium.Marker()` pins pinpoint exact latitude/longitude locations and can attach interactive `popup` labels that display additional text or HTML details when clicked.

---

### **Question 6**

**What type of map does a Choropleth map represent?**

* **Options:**
* **A** *(1st)* — Stamen Toner
* **B** *(2nd)* — Thematic
* **C** *(3rd)* — Open Street Map
* **D** *(4th)* — Stamen Terrain


* **Correct Answer:** **B *(2nd option)* — Thematic**
* **Explanation:** A Choropleth map is a **thematic** map in which geographic boundaries (such as countries, states, or counties) are shaded or patterned in proportion to a statistical variable.

---

### **Question 7**

**True or False. Folium is a Python library used for creating interactive maps and visualizations.**

* **Options:**
* **A** *(1st)* — False
* **B** *(2nd)* — True


* **Correct Answer:** **B *(2nd option)* — True**
* **Explanation:** Folium bridges Python data wrangling with the Leaflet.js mapping library to generate interactive pan-and-zoom geospatial maps.

---

### **Question 8**

**To create a choropleth map of a region of interest, Folium requires a ______ file that includes geospatial data of the region.**

* **Options:**
* **A** *(1st)* — Geo
* **B** *(2nd)* — GeoJson
* **C** *(3rd)* — Json
* **D** *(4th)* — HTML


* **Correct Answer:** **B *(2nd option)* — GeoJson**
* **Explanation:** `folium.Choropleth(geo_data=...)` requires a **GeoJSON** file defining the polygon coordinates and feature identifiers for each geographic region.

---

### **Question 9**

**Which of the following are specialized plot types in Seaborn? Select two.**

* **Options:**
* **A** *(1st)* — Pie plot
* **B** *(2nd)* — Bar plot
* **C** *(3rd)* — Categorical plot
* **D** *(4th)* — Regression plot


* **Correct Answers:** **C & D *(3rd and 4th options)***
* **Categorical plot** (`catplot`)
* **Regression plot** (`regplot` / `lmplot`)


* **Explanation:** Seaborn provides specialized high-level interfaces for **regression plots** (`regplot`, `lmplot` with fitted trend lines and confidence intervals) and **categorical plots** (`catplot`, `swarmplot`, `violinplot`, `boxenplot`), whereas Seaborn does not include a built-in pie chart function.

---

### **Question 10**

**What type of data do Waffle Charts represent?**

* **Options:**
* **A** *(1st)* — Statistical
* **B** *(2nd)* — Numerical
* **C** *(3rd)* — Sequential
* **D** *(4th)* — Categorical


* **Correct Answer:** **D *(4th option)* — Categorical**
* **Explanation:** A waffle chart displays progress toward a target or part-to-whole proportions across discrete **categorical** groups using a grid of colored tiles.

---

### **Quick Answer Key**

| Question | Option Letter & Position | Correct Answer(s) |
| --- | --- | --- |
| **Q1** | **A** *(1st)* | **True** |
| **Q2** | **B** *(2nd)* | **True** |
| **Q3** | **B** *(2nd)* | **True** |
| **Q4** | **A** *(1st)* | **True** |
| **Q5** | **A** *(1st)* | **True** |
| **Q6** | **B** *(2nd)* | **Thematic** |
| **Q7** | **B** *(2nd)* | **True** |
| **Q8** | **B** *(2nd)* | **GeoJson** |
| **Q9** | **C, D** *(3rd, 4th)* | **Categorical plot** <br>

<br> **Regression plot** |
| **Q10** | **D** *(4th)* | **Categorical** |

**Compact Sequence:** `1: A | 2: B | 3: B | 4: A | 5: A | 6: B | 7: B | 8: B | 9: C, D | 10: D`
