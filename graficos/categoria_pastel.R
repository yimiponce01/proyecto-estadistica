library(ggplot2)

grafico_categoria_pastel <-
  ggplot(
    tabla_categoria,
    aes(
      x = "",
      y = Freq,
      fill = nombre
    )
  ) +
  geom_col(
    width = 1,
    color = "white"
  ) +
  coord_polar(theta = "y") +
  theme_void() +
  geom_text(
    aes(
      label = paste0(round(hi * 100,1), "%")
    ),
    position = position_stack(vjust = 0.5),
    color = "white",
    size = 4
  ) +
  labs(fill = "Categoría")