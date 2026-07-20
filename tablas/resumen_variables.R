library(tibble)

tabla_resumen_variables <- tibble(
  
  Variable = c(
    "Categoría del animal",
    "Raza del animal",
    "Sexo del animal",
    "Estado del animal",
    "Estado de incubación",
    "Nacimientos registrados",
    "Muertes registradas",
    "Cantidad de animales",
    "Pollitos incubados",
    "Producción de leche (L)",
    "Producción de huevos",
    "Ingresos económicos (S/)",
    "Gastos económicos (S/)"
  ),
  
  Tipo = c(
    "Cualitativa",
    "Cualitativa",
    "Cualitativa",
    "Cualitativa",
    "Cualitativa",
    "Cuantitativa discreta",
    "Cuantitativa discreta",
    "Cuantitativa discreta",
    "Cuantitativa discreta",
    "Cuantitativa continua",
    "Cuantitativa continua",
    "Cuantitativa continua",
    "Cuantitativa continua"
  ),
  
  Escala = c(
    "Nominal",
    "Nominal",
    "Nominal",
    "Nominal",
    "Nominal",
    "Razón",
    "Razón",
    "Razón",
    "Razón",
    "Razón",
    "Razón",
    "Razón",
    "Razón"
  ),
  
  `Tabla de origen` = c(
    "categorias_animales / animales",
    "razas / animales",
    "animales",
    "animales",
    "incubacion",
    "nacimientos",
    "muertes",
    "animales",
    "incubacion",
    "produccion_leche",
    "produccion_huevos",
    "ingresos",
    "gastos"
  )
  
)