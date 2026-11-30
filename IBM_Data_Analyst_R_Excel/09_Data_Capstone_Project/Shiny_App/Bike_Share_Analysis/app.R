library(shiny)
library(tidyverse)

# Ensure adult.csv is present in the working directory
if (!file.exists("adult.csv")) {
  url <- "https://cf-courses-data.s3.us.cloud-object-storage.appdomain.cloud/IBM-DV0151EN-SkillsNetwork/labs/module_4/starter_code/adult.csv"
  download.file(url, destfile = "adult.csv", mode = "wb")
}

# Read dataset and convert column names to lowercase to match UI input strings
adult <- read_csv("adult.csv", show_col_types = FALSE)
names(adult) <- tolower(names(adult))

# ==============================================================================
# 1. USER INTERFACE (UI)
# ==============================================================================
ui <- fluidPage(
  style = "padding-top: 20px;",
  
  # Task 1: Application Title & Description
  titlePanel(title = "Trends in Demographics and Income"),
  p("Explore the difference between people who earn less than 50K and more than 50K. You can filter the data by country, then explore various demographic information."),
  
  # Task 2: Country Filter Row
  fluidRow(
    column(
      12,
      wellPanel(
        selectInput(
          inputId  = "country",
          label    = "Country:",
          choices  = c("United-States", "Canada", "Mexico", "Germany", "Philippines"),
          selected = "United-States"
        )
      )
    )
  ),
  
  # Task 3: Continuous Variables Control & Plot Row
  fluidRow(
    column(
      3,
      wellPanel(
        p("Select a continuous variable and graph type (histogram or boxplot) to view on the right."),
        radioButtons(
          inputId  = "continuous_variable",
          label    = "Continuous:",
          choices  = c("age", "hours_per_week"),
          selected = "age"
        ),
        radioButtons(
          inputId  = "graph_type",
          label    = "Graph:",
          choices  = c("histogram", "boxplot"),
          selected = "histogram"
        )
      )
    ),
    column(9, plotOutput("p1"))
  ),
  
  # Task 4: Categorical Variables Control & Plot Row
  fluidRow(
    column(
      3,
      wellPanel(
        p("Select a categorical variable to view bar chart on the right. Use the check box to view a stacked bar chart to combine the income levels into one graph."),
        radioButtons(
          inputId  = "categorical_variable",
          label    = "Categorical:",
          choices  = c("education", "workclass", "sex"),
          selected = "education"
        ),
        checkboxInput(
          inputId = "is_stacked",
          label   = "Stack bars",
          value   = FALSE
        )
      )
    ),
    column(9, plotOutput("p2"))
  )
)

# ==============================================================================
# 2. SERVER LOGIC
# ==============================================================================
server <- function(input, output) {
  
  # Reactive filter by selected country
  df_country <- reactive({
    adult %>% filter(native_country == input$country)
  })
  
  # Task 5: Continuous Variable Plot (Histogram or Boxplot)
  output$p1 <- renderPlot({
    if (input$graph_type == "histogram") {
      ggplot(df_country(), aes(x = .data[[input$continuous_variable]])) +
        geom_histogram(bins = 30, fill = "steelblue", color = "white") +
        labs(
          x     = input$continuous_variable,
          y     = "Number of People",
          title = paste("Trend of", input$continuous_variable)
        ) +
        facet_wrap(~prediction) +
        theme_minimal()
    } else {
      ggplot(df_country(), aes(y = .data[[input$continuous_variable]])) +
        geom_boxplot(fill = "lightblue", color = "darkblue") +
        coord_flip() +
        labs(
          x     = "Number of People",
          y     = input$continuous_variable,
          title = paste("Trend of", input$continuous_variable)
        ) +
        facet_wrap(~prediction) +
        theme_minimal()
    }
  })
  
  # Task 6: Categorical Variable Plot (Faceted or Stacked Bar Chart)
  output$p2 <- renderPlot({
    p <- ggplot(df_country(), aes(x = .data[[input$categorical_variable]])) +
      labs(
        x     = input$categorical_variable,
        y     = "Number of People",
        title = paste("Trend of", input$categorical_variable)
      ) +
      theme_minimal() +
      theme(
        axis.text.x     = element_text(angle = 45, hjust = 1),
        legend.position = "bottom"
      )
    
    if (input$is_stacked) {
      p + geom_bar(aes(fill = prediction), position = "stack")
    } else {
      p +
        geom_bar(aes(fill = .data[[input$categorical_variable]])) +
        facet_wrap(~prediction)
    }
  })
}

# ==============================================================================
# 3. LAUNCH APPLICATION
# ==============================================================================
shinyApp(ui = ui, server = server)