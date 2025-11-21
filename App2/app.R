library(shiny)
library(ggplot2)
library(dplyr)

hist1 <- function(df) {
  df2 %>%
    ggplot(aes(x = País, fill = Categoría)) +
    geom_histogram(stat = "count") +
    labs(title = "Categoría por País",
         x = "País",
         y = "Categoría",
         fill = "País") +
    theme_minimal(base_size = 14)
}

# --- UI ---
ui <- fluidPage(
  titlePanel("Ingresos en Turismo por País"),

  sidebarLayout(
    sidebarPanel(
      helpText("Histograma por Categorías")
    ),
    mainPanel(
      plotOutput("plotHist")
    )
  )
)

# --- Server ---
server <- function(input, output) {

  output$plotHist <- renderPlot({
    hist1(df2)
  })

}

# --- Lanzar App ---
shinyApp(ui = ui, server = server)
