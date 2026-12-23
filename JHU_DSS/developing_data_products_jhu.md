# Developing Data Products (Johns Hopkins University)

This guide covers **Quiz 1** (Shiny Apps & Shiny Gadgets) and **Quiz 2** (R Markdown & Leaflet).

---

## Quiz 1: Shiny Apps & Shiny Gadgets

### Question 1
**Prompt:** Which of the following are absolutely necessary for creating a functioning shiny app? *(Check all that apply)*
* **Correct Answers:**
  * **A `ui.R` file containing a call to `shinyUI()`**
  * **A `server.R` file containing a call to `shinyServer()`**
* **Explainer:** In the classic two-file Shiny architecture, both a user interface definition (`ui.R`) and a server logic definition (`server.R`) are strictly required. Custom CSS or hosting configuration files are optional.

### Question 2
**Prompt:** What is incorrect about the following syntax in `ui.R`?
```R
library(shiny)
shinyUI(pageWithSidebar(
  headerPanel("Data science FTW!"),
  sidebarPanel(
     h2('Big text')
     h3('Sidebar')
  ),
  mainPanel(
     h3('Main Panel text')
  )
))
```
* **Correct Answer:** **Missing a comma in the sidebar panel**
* **Explainer:** UI elements inside layout functions like `sidebarPanel(...)` are passed as arguments and must be separated by commas. There is a missing comma after `h2('Big text')`.

### Question 3
**Prompt:** Why isn't the `galton` histogram Shiny app doing what we want? *(Check all that apply.)*
* **Correct Answer:** **The `server.R` output name isn't the same as the `plotOutput` command used in `ui.R`.**
* **Explainer:** `ui.R` calls `plotOutput('newHist')`, whereas `server.R` renders to `output$myHist`. The output IDs must match exactly for Shiny reactivity to bind them.

### Question 4
**Prompt:** What are the main differences between creating a Shiny Gadget and creating a regular Shiny App? *(Check all that apply)*
* **Correct Answers:**
  * **Shiny Gadgets are designed to be used by R users in the middle of a data analysis.**
  * **Shiny Gadgets are designed to have small user interfaces that fit on one page.**
* **Explainer:** Built with `miniUI`, Shiny Gadgets are compact, single-page interactive tools run inside RStudio to help analysts interactively explore, brush, or select data during an analysis session.

### Question 5
**Prompt:** Why isn’t the `pickXY()` gadget script doing what we want?
* **Correct Answer:** **No arguments are defined for `pickXY()`**
* **Explainer:** `pickXY <- function()` has an empty parameter list `()`. To plot and brush points from a dataset, a data argument must be passed into the function.

---

## Quiz 2: R Markdown & Leaflet

### Question 1
**Prompt:** What is rmarkdown? *(Check all that apply.)*
* **Correct Answers:**
  * **A simplified format that, when interpreted, incorporates your R analysis into your document.**
  * **A format that can be interpreted into markdown (which is a simplified markup language).**
* **Explainer:** R Markdown combines narrative text, markdown formatting, and executable R code chunks to produce reproducible HTML, PDF, or presentation reports.

### Question 2
**Prompt:** In rmarkdown presentations, in the options for code chunks, what command prevents the code from being repeated before results in the final interpreted document?
* **Correct Answer:** **`echo = FALSE`**
* **Explainer:** `echo = FALSE` hides the R source code in the final rendered output while still executing the code and displaying its output/plots.

### Question 3
**Prompt:** In rmarkdown presentations, in the options for code chunks, what prevents the code from being interpreted?
* **Correct Answer:** **`eval = FALSE`**
* **Explainer:** `eval = FALSE` displays the code chunk in the document without executing (evaluating) it.

### Question 4
**Prompt:** What is leaflet? *(Check all that apply.)*
* **Correct Answers:**
  * **A javascript library for creating interactive maps**
  * **An R package interface to the javascript library of the same name**
* **Explainer:** Leaflet is a popular open-source JavaScript mapping library, and the `leaflet` R package wraps it via `htmlwidgets` so R users can build interactive web maps directly from R.

### Question 5
**Prompt:** The R command `df %>% leaflet() %>% addTiles()` is equivalent to what? *(Check all that apply)*
* **Correct Answers:**
  * **`leaflet(df) %>% addTiles()`**
  * **`addTiles(leaflet(df))`**
* **Explainer:** The `%>%` pipe operator inserts the left-hand expression as the first argument to the right-hand function. Passing `df` into `leaflet()` and then into `addTiles()` nests to `addTiles(leaflet(df))`.

### Question 6
**Prompt:** If I want to add popup icons to my leaflet map in R, I should use:
* **Correct Answer:** **`addMarkers`**
* **Explainer:** `addMarkers()` places marker icons on a Leaflet map and supports interactive popups via its `popup` argument.