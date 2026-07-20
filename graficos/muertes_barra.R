library(ggplot2)
library(dplyr)

grafico_muertes_barra <-
  ggplot(
    tabla_muertes %>% filter(anio != "Total"),
    aes(
      x = anio,
      y = Freq
    )
  ) +
  geom_col(
    fill = "#5DA5E3",
    color = "black"
  ) +
  geom_text(
    aes(label = Freq),
    vjust = -0.3,
    size = 4
  ) +
  labs(
    title = "Muertes Registradas por Año",
    x = "Año",
    y = "Frecuencia"
  ) +
  theme_minimal() +
  theme(
    plot.title = element_text(
      hjust = 0.5,
      face = "bold"
    )
  )