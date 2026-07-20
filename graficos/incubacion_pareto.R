library(ggplot2)
library(dplyr)

grafico_incubacion_pareto <-
  
  grafico_pareto(
    
    datos = tabla_incubacion %>%
      filter(estado != "Total"),
    
    variable = estado,
    
    frecuencia = Freq,
    
    porcentaje = hi,
    
    titulo = "Diagrama de Pareto del Estado de los Procesos de Incubación",
    
    eje_x = "",
    
    eje_y = "Frecuencia"
    
  )

grafico_incubacion_pareto