library(dplyr)

# Producción de leche
leche <- produccion %>%
  filter(
    id_tipo_produccion == 1,
    !is.na(cantidad)
  )

# Número de clases (Regla de Sturges)
k <- round(
  1 + 3.322 * log10(nrow(leche))
)

# Histograma sin graficar
hist_leche <- hist(
  leche$cantidad,
  breaks = k,
  plot = FALSE
)

# Tabla de frecuencias agrupada
tabla_leche <- data.frame(
  Li = head(hist_leche$breaks, -1),
  Ls = tail(hist_leche$breaks, -1),
  xi = hist_leche$mids,
  Freq = hist_leche$counts
)

tabla_leche$Fi <- cumsum(tabla_leche$Freq)

tabla_leche$hi <- round(
  tabla_leche$Freq /
    sum(tabla_leche$Freq),
  5
)

tabla_leche$Hi <- round(
  cumsum(tabla_leche$hi),
  5
)

tabla_leche$hiPorc <- round(
  tabla_leche$hi * 100,
  3
)

tabla_leche$HiPorc <- round(
  tabla_leche$Hi * 100,
  3
)

# Fila Total
tabla_leche <- rbind(
  tabla_leche,
  data.frame(
    Li = NA,
    Ls = NA,
    xi = NA,
    Freq = sum(tabla_leche$Freq),
    Fi = sum(tabla_leche$Freq),
    hi = 1,
    Hi = 1,
    hiPorc = 100,
    HiPorc = 100
  )
)

# Mostrar "Total" en la primera columna
tabla_leche$Li <- as.character(tabla_leche$Li)
tabla_leche$Li[nrow(tabla_leche)] <- "Total"


library(dplyr)

datos_leche <- produccion %>%
  filter(
    id_tipo_produccion == 1,
    !is.na(cantidad)
  )

medidas_central_leche <- tibble(
  Medida = c(
    "Media aritmética (X̄)",
    "Mediana (Me)",
    "Moda (Mo)",
    "Media geométrica (Xg)",
    "Media armónica (Mh)"
  ),
  Valor = c(
    round(mean(datos_leche$cantidad), 2),
    round(median(datos_leche$cantidad), 2),
    names(sort(table(datos_leche$cantidad), decreasing = TRUE))[1],
    round(exp(mean(log(datos_leche$cantidad))), 2),
    round(length(datos_leche$cantidad) /
            sum(1 / datos_leche$cantidad), 2)
  )
)

medidas_dispersion_leche <- tibble(
  Medida = c(
    "Varianza muestral (S²)",
    "Desviación estándar (S)",
    "Coeficiente de variación (CV%)"
  ),
  Valor = c(
    round(var(datos_leche$cantidad), 2),
    round(sd(datos_leche$cantidad), 2),
    paste0(
      round(
        sd(datos_leche$cantidad) /
          mean(datos_leche$cantidad) * 100,
        2
      ),
      "%"
    )
  )
)