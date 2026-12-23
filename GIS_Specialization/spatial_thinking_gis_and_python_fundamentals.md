# Spatial Thinking, GIS Concepts & Python Fundamentals

---

## Part 1: Foundations of Spatial Thinking and GIS Concepts

### Question 1
**Prompt:** A teammate reviewing a web map says, “Greenland looks almost as big as Africa. Is the data wrong?” Which explanation best addresses this concern?
* **Correct Answer:** **The map projection distorts area, especially near the poles**
* **Explainer:** Flattening Earth's 3D sphere onto a 2D cylindrical projection (such as Mercator) severely exaggerates surface area at high latitudes.

### Question 2
**Prompt:** Why is Web Mercator commonly used for navigation and direction?
* **Correct Answer:** **It preserves local shape and direction**
* **Explainer:** Mercator is a conformal projection, meaning lines of constant bearing are straight and local angles/shapes remain accurate.

### Question 3
**Prompt:** A city analyst wants to map average temperature variation across the city surface. Which data type is most appropriate?
* **Correct Answer:** **Raster grid**
* **Explainer:** Continuous phenomena (like temperature, elevation, or precipitation) are best represented as a continuous grid of cells (raster).

### Question 4
**Prompt:** A map needs to display individual building footprints and road centerlines. Which data type best supports this requirement?
* **Correct Answer:** **Vector**
* **Explainer:** Discrete features with defined boundaries are modeled as vector points, lines (road centerlines), and polygons (building footprints).

### Question 5
**Prompt:** A non-technical stakeholder assumes a map shows “exact reality.” What is the most accurate response?
* **Correct Answer:** **Maps represent reality based on design and data choices**
* **Explainer:** Every map is a generalized abstraction shaped by projection, scale, classification, and symbology decisions.

### Question 6
**Prompt:** A planning team compares two maps of the same area that look noticeably different. What is the most likely reason?
* **Correct Answer:** **Different coordinate systems or projections are used**
* **Explainer:** Using different map projections alters shapes, areas, angles, and orientations of the same underlying geographic data.

### Question 7
**Prompt:** Which component defines how coordinates relate to the Earth’s surface?
* **Correct Answer:** **Datum**
* **Explainer:** A geodetic datum provides the reference frame (ellipsoid and anchor point) tying coordinate values to physical locations on Earth.

### Question 8
**Prompt:** A public health analyst wants to identify clusters of disease cases across a city. Which GIS capability best supports this task?
* **Correct Answer:** **Spatial cluster or hot spot analysis**
* **Explainer:** Spatial statistics (such as hot spot analysis) detect statistically significant geographic concentrations of events.

### Question 9
**Prompt:** What are key differences between vector and raster data?
* **Correct Answer:** **Vector data represents discrete features**
* **Explainer:** Vector models store discrete geometric shapes (points, lines, polygons), whereas raster models store values across uniform grid cells.

### Question 10
**Prompt:** Which of the following statements are true?
* **Correct Answers:**
  * **The Robinson Projection is designed on balancing distortion across shape, size, and direction.**
  * **The Goode’s Homolosine Projection better preserves shape and size by creating an interrupted map.**
* **Explainer:** Robinson is a compromise projection minimizing visual distortion overall, while Goode's Homolosine uses an interrupted layout to preserve equal area.

---

## Part 2: Python Fundamentals (Pandas, NumPy, Dictionaries & Matplotlib)

### Question 1
**Prompt:** Find the default for `axis` in `pandas.DataFrame.drop`.
* **Correct Answer:** **`0`**
* **Explainer:** By default, `axis=0` drops rows (index labels), while `axis=1` drops columns.

### Question 2
**Prompt:** Select the default option for the `kind` input parameter for `np.sort`.
* **Correct Answer:** **`quicksort`**
* **Explainer:** NumPy's `np.sort` defaults to `kind='quicksort'` for general sorting performance.

### Question 3
**Prompt:** What does `get_element([1, 7, 3, 5])` return?
```python
def get_element(lst):
  new_lst = []
  for i in lst:
    new_lst.append(i**2)
    return lst[1]
```
* **Correct Answer:** **`7`**
* **Explainer:** Because `return lst[1]` is indented inside the `for` loop, the function exits on the very first iteration and returns the element at index `1`, which is `7`.

### Question 4
**Prompt:** What is the output of `my_dict['this one']`?
```python
my_dict = {'peaches': 'cream', 'cat': 'dog', 'this one': 'that one'}
my_dict['this one']
```
* **Correct Answer:** **`'that one'`**
* **Explainer:** Indexing a dictionary by a key retrieves its associated value.

### Question 5
**Prompt:** What are the keys in `my_dict`?
* **Correct Answer:** **`'peaches', 'cat', 'this one'`**
* **Explainer:** Dictionary keys are the string identifiers on the left side of each `key: value` pair.

### Question 6
**Prompt:** What are the values in `my_dict`?
* **Correct Answer:** **`'cream', 'dog', 'that one'`**
* **Explainer:** Dictionary values are the data entries on the right side of each `key: value` pair.

### Question 7
**Prompt:** What happens when `save_plot(x, y)` is called?
```python
import matplotlib.pyplot as plt


def save_plot(x, y):
  plt.plot(x, y)
  plt.savefig('new_plot')
```
* **Correct Answer:** **A plot is outputted and saved as `'new_plot'`.**
* **Explainer:** `plt.plot(x, y)` generates the figure, and `plt.savefig('new_plot')` writes the rendered image to disk.