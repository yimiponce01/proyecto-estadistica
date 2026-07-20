library(dplyr)

tabla_animales <-
  animales %>%
  mutate(anio = format(fecha_ingreso, "%Y")) %>%
  count(anio, name = "Freq") %>%
  mutate(
    Fi = cumsum(Freq),
    hi = round(Freq / sum(Freq), 3),
    Hi = round(Fi / sum(Freq), 3),
    hiPorc = round((Freq / sum(Freq)) * 100, 2),
    HiPorc = round((Fi / sum(Freq)) * 100, 2)
  )

tabla_animales <-
  bind_rows(
    tabla_animales,
    tibble(
      anio = "Total",
      Freq = sum(tabla_animales$Freq),
      Fi = NA,
      hi = 1.000,
      Hi = NA,
      hiPorc = 100.00,
      HiPorc = NA
    )
  )

# ==========================================
# MEDIDAS DE TENDENCIA CENTRAL
# ==========================================

datos_animales <- tabla_animales$Freq[tabla_animales$anio != "Total"]

media_animales <- mean(datos_animales)
mediana_animales <- median(datos_animales)

moda_animales <- {
  ux <- unique(datos_animales)
  ux[which.max(tabulate(match(datos_animales, ux)))]
}

if(max(table(datos_animales)) == 1){
  moda_animales <- "No presenta"
}

media_geometrica_animales <-
  exp(mean(log(datos_animales)))

media_armonica_animales <-
  length(datos_animales) /
  sum(1/datos_animales)

tabla_tendencia_animales <-
  tibble(
    Medida = c(
      "Media aritmética (X̄)",
      "Mediana (Me)",
      "Moda (Mo)",
      "Media geométrica (Xg)",
      "Media armónica (Mh)"
    ),
    Valor = c(
      round(media_animales,2),
      round(mediana_animales,2),
      as.character(moda_animales),
      round(media_geometrica_animales,2),
      round(media_armonica_animales,2)
    )
  )


# ==========================================
# MEDIDAS DE DISPERSIÓN
# ==========================================

varianza_animales <-
  var(datos_animales)

desviacion_animales <-
  sd(datos_animales)

cv_animales <-
  (desviacion_animales/media_animales)*100

tabla_dispersion_animales <-
  tibble(
    Medida = c(
      "Varianza muestral (S²)",
      "Desviación estándar (S)",
      "Coeficiente de variación (CV%)"
    ),
    Valor = c(
      round(varianza_animales,2),
      round(desviacion_animales,2),
      paste0(round(cv_animales,2),"%")
    )
  )