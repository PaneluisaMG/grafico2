# Gráfico de pirámides
library(highcharter)

pira <- function(df) {
  df2 %>%
    highchart() %>%
    hc_chart(type = 'columnpyramid') %>%
    hc_xAxis(categories = df2$Categoría) %>%
    hc_add_series(df2, name = 'Gráfico de Pirámides',
                  ShowInLegend = TRUE,
                  dataLabels = list(enabled = TRUE)) %>%
    hc_credits(enabled = TRUE,
               text = 'www.espoch.edu.ec',
               href = 'https://www.espoch.edu.ec') %>%
    hc_exporting(enabled = TRUE) %>%
    hc_plotOptions(series = list(animation = FALSE))
}
