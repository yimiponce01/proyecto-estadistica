library(ggplot2)
library(dplyr)
library(ggrepel)

#----------------------------------------------------------
# Tema para gráficos de pastel
#----------------------------------------------------------

tema_pastel <- function(){
  
  theme_void(base_size = 14) +
    
    theme(
      
      legend.position = "none",
      
      plot.title = element_text(
        hjust = 0.5,
        face = "bold",
        size = 16
      )
      
    )
  
}

#----------------------------------------------------------
# Función para gráficos de pastel
#----------------------------------------------------------

grafico_pastel_cualitativa <- function(datos,
                                       variable,
                                       frecuencia,
                                       porcentaje){
  
  datos <- datos %>%
    
    mutate(
      
      fraccion = {{frecuencia}} / sum({{frecuencia}}),
      
      ymax = cumsum(fraccion),
      
      ymin = lag(ymax, default = 0),
      
      y = (ymax + ymin)/2,
      
      angulo = 2*pi*y,
      
      x = sin(angulo),
      
      ylab = cos(angulo),
      
      etiqueta = paste0(
        {{variable}},
        "\n",
        {{frecuencia}},
        " (",
        round({{porcentaje}}*100,1),
        "%)"
      )
      
    )
  
  ggplot(
    datos,
    aes(
      x = 1,
      y = {{frecuencia}},
      fill = {{variable}}
    )
  ) +
    
    geom_col(
      color = "white",
      linewidth = 0.4
    )+
    
    coord_polar(theta = "y") +
    
    xlim(0.5,1.8) +
    
    geom_text(
      
      data = datos %>%
        filter({{porcentaje}} >= 0.05),
      
      aes(label = etiqueta),
      
      position = position_stack(vjust = 0.5),
      
      colour = "white",
      
      fontface = "bold",
      
      size = 4
      
    ) +
    
    geom_label_repel(
      
      data = datos %>%
        filter({{porcentaje}} < 0.05),
      
      aes(
        x = 1.30,
        y = y,
        label = etiqueta
      ),
      
      inherit.aes = FALSE,
      
      direction = "y",
      
      nudge_x = 0.55,
      
      force = 15,
      
      force_pull = 0.5,
      
      box.padding = 0.8,
      
      point.padding = 0.6,
      
      max.overlaps = Inf,
      
      min.segment.length = 0,
      
      segment.size = 0.8,
      
      segment.color = "black",
      
      fill = "white",
      
      label.size = 0.3,
      
      size = 4
    ) +
    
    tema_pastel()
  
}