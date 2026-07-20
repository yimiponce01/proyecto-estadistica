library(ggplot2)
library(dplyr)

grafico_incubacion_barra <-
  
  grafico_barras_cualitativa(
    
    datos = tabla_incubacion %>%
      filter(estado != "Total"),
    
    variable = estado,
    
    frecuencia = Freq,
    
    porcentaje = hi,
    
    eje_x = "",
    
    eje_y = "Frecuencia"
    
  ) +
  
  scale_fill_manual(
    
    values = c(
      
      "Finalizado" = "#F8766D",
      
      "Problemas sanitarios" = "#00BFC4"
      
    )
    
  )

grafico_incubacion_barra