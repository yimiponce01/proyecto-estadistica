library(gt)
library(dplyr)

#=========================
# TABLA DE RAZAS
#=========================

tabla_raza <-
  animales %>%
  count(raza, name = "Freq") %>%
  arrange(desc(Freq)) %>%
  mutate(
    hi = Freq / sum(Freq),
    Hi = cumsum(hi),
    HiPorc = Hi * 100
  ) %>%
  mutate(
    hi = round(hi, 3),
    Hi = round(Hi, 3),
    HiPorc = round(HiPorc, 1)
  )

#=========================
# FILA TOTAL
#=========================

tabla_raza <-
  bind_rows(
    tabla_raza,
    tibble(
      raza = "Total",
      Freq = sum(tabla_raza$Freq),
      hi = 1.000,
      Hi = 1.000,
      HiPorc = 100.0
    )
  )