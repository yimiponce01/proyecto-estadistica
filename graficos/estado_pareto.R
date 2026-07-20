library(ggplot2)

grafico_estado_pareto <-
  
  grafico_pareto(
    
    datos = tabla_estado %>%
      filter(estado != "Total"),
    
    variable = estado,
    
    frecuencia = Freq,
    
    porcentaje = hi,
    
    titulo = "Diagrama de Pareto del Estado de los Animales",
    
    eje_x = "",
    
    eje_y = "Frecuencia"
    
  )

grafico_estado_pareto