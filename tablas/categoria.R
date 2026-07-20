############################################################
# CATEGORÍA DE ANIMAL
# Variable cualitativa nominal
############################################################

library(dplyr)
library(ggplot2)

#====================================================
# TABLA DE FRECUENCIAS
#====================================================

tabla_categoria <- animales %>%
  left_join(
    categorias_animales,
    by = c("id_categoria" = "id_categoria")
  ) %>%
  count(nombre, name = "Freq") %>%
  arrange(desc(Freq)) %>%
  mutate(
    nombre = ifelse(
      is.na(nombre),
      "Sin categoría asignada",
      nombre
    ),
    hi = round(Freq / sum(Freq), 3),
    Hi = round(cumsum(hi), 3),
    HiPorc = round(Hi * 100, 1)
  )

# Copia para mostrar en el informe
tabla_categoria_mostrar <- tabla_categoria

tabla_categoria_mostrar$nombre <- as.character(tabla_categoria_mostrar$nombre)

tabla_categoria_mostrar <- bind_rows(
  tabla_categoria_mostrar,
  tibble(
    nombre = "Total",
    Freq = sum(tabla_categoria$Freq),
    hi = 1.000,
    Hi = 1.000,
    HiPorc = 100.0
  )
)

#====================================================
# GRÁFICO DE BARRAS
#====================================================

grafico_categoria_barras <-
  
  ggplot(
    tabla_categoria,
    aes(
      x = reorder(nombre, -Freq),
      y = Freq,
      fill = nombre
    )
  ) +
  
  geom_col() +
  
  geom_text(
    aes(label = Freq),
    vjust = -0.3,
    size = 4
  ) +
  
  labs(
    
    title = "Frecuencia de Categorías de Animales",
    
    x = "Categoría",
    
    y = "Frecuencia"
    
  ) +
  
  theme_minimal() +
  
  theme(
    
    legend.position = "none",
    
    axis.text.x = element_text(
      angle = 30,
      hjust = 1
    )
    
  )

#====================================================
# GRÁFICO CIRCULAR
#====================================================

grafico_categoria_pastel <-
  
  ggplot(
    tabla_categoria,
    aes(
      x = "",
      y = Freq,
      fill = nombre
    )
  ) +
  
  geom_col(
    width = 1,
    color = "white"
  ) +
  
  coord_polar("y") +
  
  theme_void() +
  
  geom_text(
    
    aes(
      
      label = paste0(round(hi * 100,1), "%")
      
    ),
    
    position = position_stack(vjust = 0.5),
    
    color = "white"
    
  ) +
  
  labs(
    
    title = "Distribución de Categorías de Animales"
    
  )