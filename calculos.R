# ==========================================================
# CÁLCULOS GENERALES DEL PROYECTO
# ==========================================================

library(readr)
library(dplyr)
library(ggplot2)
library(gt)

setwd("D:/CURSOS 2026-1/ESTADISTICA/PROYECTO DE INVS")

# ==========================================================
# CARGA DE BASES DE DATOS
# ==========================================================

animales <- read_csv("datos/animales_rows.csv")

categorias_animales <- read_csv("datos/categorias_animales_rows.csv")

produccion <- read_csv("datos/produccion_rows.csv")

ingresos <- read_csv("datos/ingresos_rows.csv")

gastos <- read_csv("datos/gastos_rows.csv")

nacimientos <- read_csv("datos/nacimientos_rows.csv")

muertes <- read_csv("datos/muertes_rows.csv")

incubacion <- read_csv("datos/incubacion_rows.csv")

alimentacion <- read_csv("datos/alimentacion_rows.csv")

# ==========================================================
# INFORMACIÓN GENERAL DE LAS BASES
# ==========================================================

glimpse(animales)
glimpse(produccion)
glimpse(ingresos)
glimpse(gastos)

names(animales)
names(categorias_animales)
names(produccion)
names(ingresos)
names(gastos)
names(nacimientos)
names(muertes)
names(incubacion)
names(alimentacion)

# ==========================================================
# RESÚMENES DESCRIPTIVOS
# ==========================================================

summary(produccion$cantidad)

summary(ingresos$monto)

summary(gastos$monto)

summary(alimentacion$cantidad_kg)

summary(nacimientos$valor_estimado)

summary(incubacion$huevos_incubados)

summary(incubacion$huevos_eclosionados)

summary(incubacion$pollitos_vivos)

summary(incubacion$dias_incubacion)

# ==========================================================
# NÚMERO DE REGISTROS
# ==========================================================

nrow(animales)

nrow(produccion)

nrow(ingresos)

nrow(gastos)

nrow(alimentacion)

nrow(incubacion)