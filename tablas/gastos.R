library(dplyr)

# Datos
datos_gastos <- gastos %>%
  filter(!is.na(monto))

# Intervalos de 5000 en 5000
breaks <- seq(0, 35000, by = 5000)

# Histograma sin graficar
h <- hist(
  datos_gastos$monto,
  breaks = breaks,
  right = FALSE,
  plot = FALSE
)

# Tabla de frecuencias
tabla_gastos <- tibble(
  Li = head(breaks, -1),
  Ls = tail(breaks, -1),
  xi = (head(breaks, -1) + tail(breaks, -1))/2,
  Freq = h$counts
) %>%
  mutate(
    Fi = cumsum(Freq),
    hi = round(Freq/sum(Freq), 2),
    Hi = round(cumsum(Freq/sum(Freq)), 2),
    hiPorc = round(Freq/sum(Freq)*100, 2),
    HiPorc = round(cumsum(Freq/sum(Freq))*100, 2)
  )

# Copia para mostrar en el informe
tabla_gastos_mostrar <- tabla_gastos

tabla_gastos_mostrar$Li <- as.character(tabla_gastos_mostrar$Li)
tabla_gastos_mostrar$Ls <- as.character(tabla_gastos_mostrar$Ls)
tabla_gastos_mostrar$xi <- as.character(tabla_gastos_mostrar$xi)

tabla_gastos_mostrar <- bind_rows(
  tabla_gastos_mostrar,
  tibble(
    Li = "Total",
    Ls = "-",
    xi = "-",
    Freq = sum(tabla_gastos$Freq),
    Fi = max(tabla_gastos$Fi),
    hi = 1,
    Hi = 1,
    hiPorc = 100,
    HiPorc = 100
  )
)

# ==========================
# MEDIDAS DE TENDENCIA CENTRAL
# ==========================

media_gastos <- mean(datos_gastos$monto)

mediana_gastos <- median(datos_gastos$monto)

moda_gastos <- as.numeric(
  names(sort(table(datos_gastos$monto),
             decreasing = TRUE)[1])
)

media_geometrica_gastos <-
  exp(mean(log(datos_gastos$monto)))

media_armonica_gastos <-
  1 / mean(1 / datos_gastos$monto)

tabla_tendencia_gastos <- tibble(
  Medida = c(
    "Media aritmética (X̄)",
    "Mediana (Me)",
    "Moda (Mo)",
    "Media geométrica (Xg)",
    "Media armónica (Mh)"
  ),
  Valor = round(c(
    media_gastos,
    mediana_gastos,
    moda_gastos,
    media_geometrica_gastos,
    media_armonica_gastos
  ), 2)
)

# ==========================
# MEDIDAS DE DISPERSIÓN
# ==========================

varianza_gastos <- var(datos_gastos$monto)

desviacion_gastos <- sd(datos_gastos$monto)

cv_gastos <-
  (desviacion_gastos / media_gastos) * 100

tabla_dispersion_gastos <- tibble(
  Medida = c(
    "Varianza muestral (S²)",
    "Desviación estándar (S)",
    "Coeficiente de variación (CV%)"
  ),
  Valor = c(
    format(round(varianza_gastos,2),
           big.mark = ","),
    round(desviacion_gastos,2),
    paste0(round(cv_gastos,2),"%")
  )
)

library(ggplot2)

grafico_gastos <- ggplot(
  tabla_gastos,
  aes(
    x = factor(
      paste(Li, "-", Ls),
      levels = paste(tabla_gastos$Li, "-", tabla_gastos$Ls)
    ),
    y = Freq,
    fill = Freq
  )
) +
  geom_col(
    color = "black",
    width = 0.8
  ) +
  geom_text(
    aes(label = Freq),
    vjust = -0.3,
    size = 4
  ) +
  scale_fill_gradient(
    low = "#FFE082",
    high = "#E65100"
  ) +
  labs(
    title = "Distribución de Gastos Económicos",
    x = "Intervalos de gastos (S/.)",
    y = "Frecuencia"
  ) +
  theme_minimal(base_size = 13) +
  theme(
    legend.position = "none",
    plot.title = element_text(
      face = "bold",
      hjust = 0.5
    ),
    axis.text.x = element_text(
      angle = 45,
      hjust = 1
    )
  )