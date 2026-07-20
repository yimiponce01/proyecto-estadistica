library(ggplot2)
library(dplyr)
library(scales)

grafico_pareto <- function(datos,
                           variable,
                           frecuencia,
                           porcentaje,
                           titulo = "",
                           eje_x = "",
                           eje_y = "Frecuencia") {
  
  datos <- datos %>%
    arrange(desc({{frecuencia}})) %>%
    mutate(
      acumulado = cumsum({{porcentaje}}) * 100
    )
  
  ggplot(datos, aes(x = reorder({{variable}}, -{{frecuencia}}))) +
    
    geom_col(
      aes(y = {{frecuencia}}),
      fill = "#4E79A7",
      width = 0.75
    ) +
    
    geom_text(
      aes(
        y = {{frecuencia}},
        label = {{frecuencia}}
      ),
      vjust = -0.3,
      fontface = "bold",
      size = 4
    ) +
    
    geom_line(
      aes(
        y = acumulado / 100 * max({{frecuencia}}),
        group = 1
      ),
      color = "#E15759",
      linewidth = 1.2
    ) +
    
    geom_point(
      aes(
        y = acumulado / 100 * max({{frecuencia}})
      ),
      color = "#E15759",
      size = 3
    ) +
    
    scale_y_continuous(
      
      name = eje_y,
      
      sec.axis = sec_axis(
        ~ . / max(datos %>% pull({{frecuencia}})) * 100,
        name = "Porcentaje acumulado (%)"
      )
      
    ) +
    
    labs(
      title = titulo,
      x = eje_x
    ) +
    
    theme_classic(base_size = 14) +
    
    theme(
      
      plot.title = element_text(
        hjust = .5,
        face = "bold"
      ),
      
      axis.title = element_text(
        face = "bold"
      )
      
    )
  
}