library(ggplot2)

grafico_raza_barra <-
  
  grafico_barras_cualitativa(
    datos = tabla_raza %>%
      filter(raza != "Total"),
    variable = raza,
    frecuencia = Freq,
    porcentaje = hi,
    eje_x = "",
    eje_y = "Frecuencia"
  )