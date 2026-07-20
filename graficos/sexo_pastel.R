library(ggplot2)
library(dplyr)

grafico_sexo_pastel <-
  
  grafico_pastel_cualitativa(
    
    datos = tabla_sexo %>%
      filter(sexo != "Total"),
    
    variable = sexo,
    
    frecuencia = Freq,
    
    porcentaje = hi
    
  ) +
  
  scale_fill_manual(
    
    values = c(
      
      "No especificado" = "#9E9E9E",
      
      "Hembra" = "#F06292",
      
      "Macho" = "#0D47A1"
      
    )
    
  )