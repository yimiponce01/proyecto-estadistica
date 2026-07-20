library(ggplot2)

grafico_nacimientos_barra <-
  ggplot(
    tabla_nacimientos |> dplyr::filter(anio != "Total"),
    aes(
      x = anio,
      y = Freq,
      fill = anio
    )
  ) +
  geom_col(color = "black") +
  geom_text(
    aes(label = Freq),
    vjust = -0.3,
    size = 4
  ) +
  labs(
    title = "Nacimientos Registrados por Año",
    x = "Año",
    y = "Cantidad de nacimientos"
  ) +
  theme_minimal() +
  theme(
    legend.position = "none",
    plot.title = element_text(
      hjust = 0.5,
      face = "bold"
    )
  )