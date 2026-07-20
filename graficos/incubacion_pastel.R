library(ggplot2)

grafico_incubacion_pastel <-
  ggplot(
    tabla_incubacion %>%
      filter(estado != "Total"),
    aes(
      x = "",
      y = Freq,
      fill = estado
    )
  ) +
  geom_col(
    width = 1,
    color = "white"
  ) +
  coord_polar(theta = "y") +
  geom_text(
    aes(label = paste0(round(hi * 100, 1), "%")),
    position = position_stack(vjust = 0.5),
    color = "white",
    size = 4
  ) +
  labs(
    title = "Estado de los Procesos de Incubación"
  ) +
  theme_void() +
  theme(
    plot.title = element_text(
      hjust = 0.5,
      face = "bold"
    ),
    legend.title = element_blank()
  )

grafico_incubacion_pastel