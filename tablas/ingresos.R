library(dplyr)

# Intervalos fijos de 5000 en 5000
cortes <- seq(0, 65000, by = 5000)

hist_ingresos <- hist(
  ingresos$monto,
  breaks = cortes,
  right = FALSE,
  plot = FALSE
)

tabla_ingresos <- tibble(
  Li = head(hist_ingresos$breaks, -1),
  Ls = tail(hist_ingresos$breaks, -1),
  xi = (Li + Ls) / 2,
  Freq = hist_ingresos$counts
) %>%
  mutate(
    Fi = cumsum(Freq),
    hi = round(Freq / sum(Freq), 2),
    Hi = round(cumsum(Freq / sum(Freq)), 2),
    hiPorc = round(Freq / sum(Freq) * 100, 2),
    HiPorc = round(cumsum(Freq / sum(Freq)) * 100, 2)
  )

# Copia 
tabla_ingresos_mostrar <- tabla_ingresos

tabla_ingresos_mostrar$Li <- as.character(tabla_ingresos_mostrar$Li)
tabla_ingresos_mostrar$Ls <- as.character(tabla_ingresos_mostrar$Ls)
tabla_ingresos_mostrar$xi <- as.character(tabla_ingresos_mostrar$xi)

tabla_ingresos_mostrar <- bind_rows(
  tabla_ingresos_mostrar,
  tibble(
    Li = "Total",
    Ls = "-",
    xi = "-",
    Freq = sum(tabla_ingresos$Freq),
    Fi = max(tabla_ingresos$Fi),
    hi = 1.00,
    Hi = 1.00,
    hiPorc = 100.00,
    HiPorc = 100.00
  )
)


library(dplyr)

medidas_central_ingresos <- tibble(
  Medida = c(
    "Media aritmética (X̄)",
    "Mediana (Me)",
    "Moda (Mo)",
    "Media geométrica (Xg)",
    "Media armónica (Mh)"
  ),
  Valor = c(
    round(mean(ingresos$monto), 2),
    round(median(ingresos$monto), 2),
    names(sort(table(ingresos$monto), decreasing = TRUE))[1],
    round(exp(mean(log(ingresos$monto))), 2),
    round(length(ingresos$monto) /
            sum(1 / ingresos$monto), 2)
  )
)

medidas_dispersion_ingresos <- tibble(
  Medida = c(
    "Varianza muestral (S²)",
    "Desviación estándar (S)",
    "Coeficiente de variación (CV%)"
  ),
  Valor = c(
    round(var(ingresos$monto), 2),
    round(sd(ingresos$monto), 2),
    paste0(
      round(
        sd(ingresos$monto) /
          mean(ingresos$monto) * 100,
        2
      ),
      "%"
    )
  )
)


library(ggplot2)

grafico_ingresos <- ggplot(
  tabla_ingresos,
  aes(
    x = factor(
      paste(Li, "-", Ls),
      levels = paste(tabla_ingresos$Li, "-", tabla_ingresos$Ls)
    ),
    y = Freq,
    fill = Freq
  )
) +
  geom_col(color = "black", width = 0.8) +
  geom_text(
    aes(label = Freq),
    vjust = -0.3,
    size = 4
  ) +
  scale_fill_gradient(
    low = "#5DADE2",
    high = "#1B4F72"
  ) +
  labs(
    title = "Distribución de Ingresos Económicos",
    x = "Intervalos de ingresos (S/.)",
    y = "Frecuencia"
  ) +
  theme_minimal(base_size = 13) +
  theme(
    legend.position = "none",
    plot.title = element_text(face = "bold", hjust = 0.5),
    axis.text.x = element_text(
      angle = 45,
      hjust = 1
    )
  )