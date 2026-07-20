library(dplyr)

# Vector con la cantidad de nacimientos por año
x <- tabla_nacimientos$Freq[tabla_nacimientos$anio != "Total"]

# Medidas de tendencia central
tabla_tendencia_nacimientos <- tibble(
  Medida = c(
    "Media aritmética (X̄)",
    "Mediana (Me)",
    "Moda (Mo)"
  ),
  Valor = c(
    round(mean(x), 2),
    round(median(x), 2),
    as.numeric(names(sort(table(x), decreasing = TRUE)[1]))
  )
)

# Medidas de dispersión
tabla_dispersion_nacimientos <- tibble(
  Medida = c(
    "Varianza muestral (S²)",
    "Desviación estándar (S)",
    "Coeficiente de variación (CV%)"
  ),
  Valor = c(
    round(var(x), 2),
    round(sd(x), 2),
    paste0(round(sd(x)/mean(x)*100,2), "%")
  )
)