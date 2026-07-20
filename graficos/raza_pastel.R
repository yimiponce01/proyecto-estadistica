library(ggplot2)
library(dplyr)

grafico_raza_pastel <-
  ggplot(
    tabla_raza |> filter(raza != "Total"),
    aes(
      x = "",
      y = Freq,
      fill = raza
    )
  ) +
  geom_col(
    width = 1,
    color = "white"
  ) +
  coord_polar(theta = "y") +
  theme_void() +
  geom_text(
    aes(label = paste0(round(hi * 100, 1), "%")),
    position = position_stack(vjust = 0.5),
    size = 3,
    color = "white"
  ) +
  labs(
    title = "Distribución de Razas de Animales",
    fill = "Raza"
  )