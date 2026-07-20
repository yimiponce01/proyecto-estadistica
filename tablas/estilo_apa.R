library(gt)

estilo_apa <- function(tabla){
  
  tabla |>
    gt() |>
    
    # Fuente
    opt_table_font(
      font = list(
        "Times New Roman"
      )
    ) |>
    
    # Opciones generales
    tab_options(
      
      table.width = pct(100),
      
      table.font.size = px(22),
      
      data_row.padding = px(8),
      
      column_labels.font.weight = "bold",
      
      table.border.top.width = px(1),
      table.border.top.color = "black",
      
      table.border.bottom.width = px(1),
      table.border.bottom.color = "black",
      
      column_labels.border.top.width = px(0),
      
      column_labels.border.bottom.width = px(1),
      column_labels.border.bottom.color = "black",
      
      table_body.border.bottom.width = px(1),
      table_body.border.bottom.color = "black",
      
      table_body.hlines.width = px(0),
      
      table_body.vlines.width = px(0),
      
      table.border.left.width = px(0),
      table.border.right.width = px(0),
      
      heading.border.bottom.width = px(0)
    ) |>
    
    # Quitar cualquier sombreado
    tab_style(
      style = cell_fill(color = "white"),
      locations = cells_body()
    ) |>
    
    # Encabezados en negrita
    tab_style(
      style = cell_text(weight = "bold"),
      locations = cells_column_labels()
    ) |>
    
    # Primera columna alineada a la izquierda
    cols_align(
      align = "left",
      columns = 1
    ) |>
    
    # Todas las demás columnas centradas
    cols_align(
      align = "center",
      columns = -1
    )
}