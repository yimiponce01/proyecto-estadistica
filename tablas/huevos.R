library(dplyr)

datos_huevos <- produccion %>%
  filter(
    id_tipo_produccion == 3,
    !is.na(cantidad),
    cantidad >= 4,
    cantidad <= 11
  )

tabla_huevos <- datos_huevos %>%
  count(cantidad, name = "Freq") %>%
  rename(Li = cantidad) %>%
  mutate(
    Ls = Li + 1,
    xi = (Li + Ls) / 2,
    Fi = cumsum(Freq),
    hi = round(Freq / sum(Freq), 3),
    Hi = round(Fi / sum(Freq), 3),
    hiPorc = round(Freq / sum(Freq) * 100, 2),
    HiPorc = round(Fi / sum(Freq) * 100, 2)
  )

# Copia para mostrar en el informe
tabla_huevos_mostrar <- tabla_huevos

tabla_huevos_mostrar$Li <- as.character(tabla_huevos_mostrar$Li)
tabla_huevos_mostrar$Ls <- as.character(tabla_huevos_mostrar$Ls)
tabla_huevos_mostrar$xi <- as.character(tabla_huevos_mostrar$xi)

# Agregar fila Total
tabla_huevos_mostrar <- bind_rows(
  tabla_huevos_mostrar,
  tibble(
    Li = "Total",
    Ls = "-",
    xi = "-",
    Freq = sum(tabla_huevos$Freq),
    Fi = max(tabla_huevos$Fi),
    hi = 1.000,
    Hi = 1.000,
    hiPorc = 100.00,
    HiPorc = 100.00
  )
)

# Ordenar las columnas
tabla_huevos_mostrar <- tabla_huevos_mostrar %>%
  select(
    Li,
    Ls,
    xi,
    Freq,
    Fi,
    hi,
    Hi,
    hiPorc,
    HiPorc
  )

library(dplyr)

medidas_central_huevos <- tibble(
  Medida = c(
    "Media aritmética (X̄)",
    "Mediana (Me)",
    "Moda (Mo)",
    "Media geométrica (Xg)",
    "Media armónica (Mh)"
  ),
  Valor = c(
    round(mean(datos_huevos$cantidad), 2),
    round(median(datos_huevos$cantidad), 2),
    names(sort(table(datos_huevos$cantidad), decreasing = TRUE))[1],
    round(exp(mean(log(datos_huevos$cantidad))), 2),
    round(length(datos_huevos$cantidad) /
            sum(1 / datos_huevos$cantidad), 2)
  )
)

medidas_dispersion_huevos <- tibble(
  Medida = c(
    "Varianza muestral (S²)",
    "Desviación estándar (S)",
    "Coeficiente de variación (CV%)"
  ),
  Valor = c(
    round(var(datos_huevos$cantidad), 2),
    round(sd(datos_huevos$cantidad), 2),
    paste0(
      round(
        sd(datos_huevos$cantidad) /
          mean(datos_huevos$cantidad) * 100,
        2
      ),
      "%"
    )
  )
)

library(ggplot2)

grafico_huevos_barra <-
  datos_huevos %>%
  count(cantidad) %>%
  ggplot(aes(x = factor(cantidad), y = n, fill = factor(cantidad))) +
  geom_col(color = "black", width = 0.75) +
  geom_text(
    aes(label = n),
    vjust = -0.3,
    size = 4
  ) +
  labs(
    title = "Distribución de la Producción de Huevos",
    x = "Cantidad de huevos",
    y = "Frecuencia"
  ) +
  scale_fill_brewer(palette = "YlOrBr") +
  theme_minimal() +
  theme(
    legend.position = "none",
    plot.title = element_text(
      hjust = 0.5,
      face = "bold",
      size = 14
    ),
    axis.title = element_text(face = "bold"),
    axis.text = element_text(size = 11)
  )