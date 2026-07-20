library(ggplot2)
library(dplyr)

grafico_sexo_barra <-
  
  grafico_barras_cualitativa(
    datos = tabla_sexo %>%
      filter(sexo != "Total"),
    variable = sexo,
    frecuencia = Freq,
    porcentaje = hi,
    eje_x = "",
    eje_y = "Frecuencia"
  )+
  scale_fill_manual(
    values = c(
      "No especificado" = "#9E9E9E",
      "Hembra" = "#F06292",
      "Macho" = "#42A5F5"
    )
  )