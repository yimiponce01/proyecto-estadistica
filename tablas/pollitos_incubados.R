library(dplyr)
library(tibble)

#-------------------------
# Medidas de tendencia central
#-------------------------

moda <- names(sort(table(incubacion$huevos_incubados), decreasing = TRUE))[1]

medidas_central_pollitos <- tibble(
  Medida = c(
    "Media aritmética (X̄)",
    "Mediana (Me)",
    "Moda (Mo)",
    "Media geométrica (Xg)",
    "Media armónica (Mh)"
  ),
  Valor = c(
    sprintf("%.2f", mean(incubacion$huevos_incubados)),
    sprintf("%.2f", median(incubacion$huevos_incubados)),
    moda,
    sprintf("%.2f", exp(mean(log(incubacion$huevos_incubados)))),
    sprintf("%.2f",
            length(incubacion$huevos_incubados) /
              sum(1/incubacion$huevos_incubados))
  )
)

#-------------------------
# Medidas de dispersión
#-------------------------

medidas_dispersion_pollitos <- tibble(
  Medida = c(
    "Varianza muestral (S²)",
    "Desviación estándar (S)",
    "Coeficiente de variación (CV%)"
  ),
  Valor = c(
    sprintf("%.2f", var(incubacion$huevos_incubados)),
    sprintf("%.2f", sd(incubacion$huevos_incubados)),
    paste0(
      sprintf("%.2f",
              sd(incubacion$huevos_incubados) /
                mean(incubacion$huevos_incubados) * 100),
      "%"
    )
  )
)