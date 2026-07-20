library(ggplot2)
library(dplyr)

grafico_pollitos_barra <-
  ggplot(
    tabla_pollitos_incubados |> filter(Intervalo != "Total"),
    aes(x = Intervalo,
        y = Freq,
        fill = Intervalo)
  ) +
  geom_col(color = "black", width = 0.8) +
  geom_text(
    aes(label = paste0(Freq, "\n(", hiPorc, "%)")),
    vjust = -0.3,
    size = 4
  ) +
  labs(
    title = "Distribución de Huevos Incubados",
    x = "Intervalo",
    y = "Frecuencia"
  ) +
  theme_minimal() +
  theme(
    legend.position = "none",
    plot.title = element_text(face = "bold", hjust = 0.5)
  )