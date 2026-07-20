library(ggplot2)
library(dplyr)

grafico_estado_barra <-
  
  grafico_barras_cualitativa(
    
    datos = tabla_estado %>%
      filter(estado != "Total"),
    
    variable = estado,
    
    frecuencia = Freq,
    
    porcentaje = hi,
    
    eje_x = "",
    
    eje_y = "Frecuencia"
    
  ) +
  
  scale_fill_manual(
    
    values = c(
      
      "Activo"   = "#43A047",   # Verde
      "Inactivo" = "#FB8C00",   # Naranja
      "Muerto"   = "#E53935",   # Rojo
      "enfermo"  = "#FDD835"    # Amarillo
      
    )
    
  )