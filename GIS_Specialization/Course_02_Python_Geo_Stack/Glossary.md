## Glossary
---

### A. Core Environment & Package Management (Module 1)

* **Anaconda**
A Python distribution and environment management ecosystem widely used by data teams to install, manage, and isolate both Python packages and their underlying non-Python binary dependencies cleanly.
* **Binary Dependency**
Low-level compiled C/C++ libraries (such as GDAL, GEOS, and PROJ) that Python geospatial packages rely on under the hood. Unlike pure-Python packages, binary dependencies are difficult to install manually without a solver like `conda`.
* **Conda**
An open-source package and environment manager included with Anaconda/Miniconda that resolves compatible versions across Python and system-level binary libraries, preventing dependency conflicts in geospatial stacks.
* **Conda Channel**
A repository or location where `conda` searches for and downloads pre-built packages (e.g., `conda-forge`). Using channels intentionally avoids mixing incompatible package builds from different sources.
* **Dependency Conflict**
An error or instability that occurs when two or more packages require incompatible versions of the same underlying library or Python interpreter.
* **GeoPandas**
A core open-source Python library that extends `pandas` DataFrames with spatial geometry support, enabling vector data analysis (points, lines, polygons), spatial joins, reprojections, and attribute aggregation.


* **Python Geospatial Stack ("Geo Stack")**
The integrated collection of Python libraries and underlying spatial binaries (such as **GeoPandas** and **Rasterio**) used together to read, process, analyze, and visualize vector and raster data.
* **Rasterio**
A core Python library for reading, writing, and analyzing geospatial raster datasets (such as satellite imagery and GeoTIFFs) as structured NumPy arrays anchored to real-world coordinates by spatial metadata.



---

### B. Reproducible Environments & Isolation (Module 2)

* **`base` Environment**
The default root Conda environment created during installation. Best practice keeps `base` clean and reserved for Conda itself rather than installing project-specific geospatial libraries into it.
* **Environment Activation**
The process of switching your active shell or terminal session to a specific isolated Conda environment so that Python commands, scripts, and notebooks use that environment's exact packages and versions.
* **Environment Isolation**
The practice of giving each project its own self-contained Conda environment so upgrading or modifying a package for one project cannot silently break another.
* **Naming Convention**
A structured, descriptive approach to naming virtual environments (e.g., reflecting the project or purpose) so collaborators immediately understand what each environment supports.
* **Provisioning**
The act of creating, configuring, and installing all required packages and versions into a clean, project-ready environment so it is prepared for analysis or deployment.
* **Reproducibility**
The ability to recreate an identical, working Python environment across different machines, teammates, and automated pipelines so analyses produce consistent results beyond your own laptop.
* **Versioning (Version Pinning)**
Intentionally specifying or constraining package versions inside an environment configuration to prevent unexpected breaking changes when environments are rebuilt later.

---

### C. Verification, Imports & Validation (Module 3)

* **Automated Pipeline**
A repeatable, scripted workflow (such as onboarding scripts or CI/CD jobs) that relies on a validated, consistent environment to execute geospatial tasks without manual intervention.
* **Environment Readiness Gate**
The professional practice of formally verifying an environment—confirming clean imports and expected package versions—before project kickoff, team onboarding, or pipeline execution.
* **Import Resolution**
The mechanism by which Python searches configured paths inside the active environment to locate and load a requested module when an `import` statement executes.
* **Silent Failure**
A subtle error where a script runs without immediately crashing—for example, by importing an unintended global package version or mismatched library—yet produces incorrect, incomplete, or irreproducible outputs downstream.
* **Troubleshooting (Setup Error Diagnostics)**
The systematic process of diagnosing environment issues by checking which environment is active, verifying package versions against project standards, and confirming clean library imports.
* **Validation**
Checking an environment or installed library (such as GeoPandas) against defined project standards to confirm it is reliable and production-ready.
* **Version-Check Script**
A lightweight Python script that explicitly imports core geospatial libraries (e.g., `geopandas`, `rasterio`) and prints their installed `__version__` attributes to confirm clean loading and version compliance before analysis begins.
