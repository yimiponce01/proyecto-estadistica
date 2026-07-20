library(dplyr)

# Vector con las frecuencias por año
x <- tabla_muertes$Freq[tabla_muertes$anio != "Total"]

# Medidas de tendencia central
tabla_tendencia_muertes <-
  tibble(
    Medida = c(
      "Media aritmética (X̄)",
      "Mediana (Me)",
      "Moda (Mo)",
      "Media geométrica (Xg)",
      "Media armónica (Mh)"
    ),
    Valor = c(
      round(mean(x), 2),
      round(median(x), 2),
      "No presenta",
      round(exp(mean(log(x))), 2),
      round(length(x) / sum(1 / x), 2)
    )
  )

# Medidas de dispersión
tabla_dispersion_muertes <-
  tibble(
    Medida = c(
      "Varianza muestral (S²)",
      "Desviación estándar (S)",
      "Coeficiente de variación (CV%)"
    ),
    Valor = c(
      round(var(x), 2),
      round(sd(x), 2),
      paste0(round(sd(x) / mean(x) * 100, 2), "%")
    )
  )