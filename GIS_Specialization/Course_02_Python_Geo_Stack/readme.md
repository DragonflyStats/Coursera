# Setup Python Geo Stack

**Course 2 of 9** in the *Geospatial Foundations & Python Tooling Specialization* on Coursera  
**Status:** Completed (November 4, 2026) | **Final Grade:** 100%

## Overview

Reliable geospatial analysis starts with a reliable Python environment. This repository contains notes, scripts, and environment-verification workflows from **Setup Python Geo Stack**, a hands-on beginner course taught by industry professionals and *ansrsource* instructors.

Through realistic scenarios and guided activities, the course covers:
- Installing core geospatial libraries (**GeoPandas** and **Rasterio**) with `conda`
- Creating isolated, reproducible virtual environments
- Applying naming and versioning practices to prevent dependency conflicts
- Running and interpreting version-check scripts to validate readiness for project kickoff, onboarding, and automated pipelines

## Course Details

- **Platform:** Coursera
- **Specialization:** *Geospatial Foundations & Python Tooling* (Course 2 of 9)
- **Level:** Beginner
- **Language:** English
- **Passing Requirement:** Pass all graded assignments

## Syllabus & Modules

| Module | Title | Focus |
| :---: | :--- | :--- |
| **1** | **Installing the Python Geospatial Stack with Conda** | Environment consistency, Anaconda dependency management, conda channels, and installing core geospatial libraries (`GeoPandas`, `Rasterio`). |
| **2** | **Creating a Reproducible Geo Environment** | Creating and activating isolated GeoPandas environments, reproducibility best practices, and provisioning project-ready setups. |
| **3** | **Verifying and Validating Your Geo Stack** | Running version-check scripts, diagnosing import/setup errors, and validating GeoPandas installations against project standards. |

## Core Workflow

1. **Install with Conda:** Use `conda` and appropriate channels (e.g., `conda-forge`) to manage binary geospatial dependencies cleanly.
2. **Isolate & Reproduce:** Create dedicated, named environments per project and apply versioning practices so workflows run reliably across machines and teams.
3. **Verify & Validate:** Run automated version-check and import-verification scripts before analysis to prevent silent failures.

## Quick Verification Script

A standard environment check confirms that core libraries import cleanly and prints their installed versions:

```python
import geopandas as gpd
import rasterio

print("GeoPandas version:", gpd.__version__)
print("Rasterio version:", rasterio.__version__)
