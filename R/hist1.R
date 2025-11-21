########################################################
#####   CLASE 26. PREGUNTA 1 EXAMEN MEDIO CICLO    #####
#####   POR:   MAYRA PANELUISA                     #####
#####   FECHA: 18/11/2025                          #####
########################################################

# Ejercicio Nro. 1.

install.packages("ggplot2")
install.packages("plotly")
install.packages("dplyr")
install.packages("DT")

library(shiny)
library(shinydashboard)
library(dplyr)
library(ggplot2)
library(readxl)

choose.files()
data <- read_excel("C:\\Users\\HP\\Documents\\grafico2\\Datos_Turismo_100.xlsx")
df <- as.data.frame(data)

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

