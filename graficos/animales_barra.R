library(ggplot2)

grafico_animales_barra <-
  ggplot(
    tabla_animales |> filter(anio != "Total"),
    aes(
      x = anio,
      y = Freq,
      fill = anio
    )
  ) +
  geom_col(color = "black") +
  geom_text(
    aes(
      label = paste0(
        Freq,
        " (",
        round(hiPorc,1),
        "%)"
      )
    ),
    vjust = -0.3,
    size = 4
  ) +
  labs(
    title = "Animales Registrados por Año",
    x = "Año",
    y = "Frecuencia"
  ) +
  theme_minimal() +
  theme(
    legend.position = "none"
  )