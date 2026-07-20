library(ggplot2)
library(scales)
library(forcats)

#------------------------------------------------------------
# Tema para gráficos de barras
#------------------------------------------------------------

tema_barras <- function() {
  
  theme_classic(base_size = 14) +
    
    theme(
      
      legend.position = "none",
      
      axis.title = element_text(
        face = "bold",
        size = 14
      ),
      
      axis.text = element_text(
        size = 12,
        color = "black"
      ),
      
      panel.grid.major.x = element_line(
        colour = "grey90"
      ),
      
      panel.grid.major.y = element_blank(),
      
      panel.grid.minor = element_blank(),
      
      plot.title = element_text(
        hjust = 0.5,
        face = "bold",
        size = 16
      )
      
    )
  
}

#------------------------------------------------------------
# Función para gráficos de barras (variables cualitativas)
#------------------------------------------------------------

grafico_barras_cualitativa <- function(datos,
                                       variable,
                                       frecuencia,
                                       porcentaje,
                                       eje_x = "",
                                       eje_y = "Frecuencia") {
  
  datos <- datos |>
    dplyr::arrange({{frecuencia}})
  
  ggplot(
    datos,
    aes(
      x = forcats::fct_reorder(
        as.factor({{variable}}),
        {{frecuencia}}
      ),
      y = {{frecuencia}},
      fill = as.factor({{variable}})
    )
  )+
    
    geom_col(
      width = 0.75,
      colour = "black",
      linewidth = 0.2,
      show.legend = FALSE
    ) +
    
    scale_fill_hue() +
    
    coord_flip(clip = "off") +
    
    geom_text(
      aes(
        y = {{frecuencia}} + max(datos |> dplyr::pull({{frecuencia}})) * 0.02,
        label = sprintf(
          "%d (%.1f%%)",
          {{frecuencia}},
          {{porcentaje}} * 100
        )
      ),
      hjust = 0,
      size = 4.2,
      fontface = "bold"
    ) +
    
    scale_y_continuous(
      limits = c(
        0,
        max(datos |> dplyr::pull({{frecuencia}})) * 1.25
      ),
      expand = c(0, 0)
    ) +
    
    labs(
      x = eje_x,
      y = eje_y
    ) +
    
    tema_barras()
  
}