library(dplyr)

tabla_nacimientos <-
  nacimientos %>%
  mutate(anio = format(fecha_nacimiento, "%Y")) %>%
  count(anio, name = "Freq") %>%
  mutate(
    hi = round(Freq / sum(Freq), 3),
    Hi = cumsum(Freq),
    HiPorc = round((Hi / sum(Freq)) * 100, 1)
  )

tabla_nacimientos <-
  bind_rows(
    tabla_nacimientos,
    tibble(
      anio = "Total",
      Freq = sum(tabla_nacimientos$Freq),
      hi = 1.000,
      Hi = sum(tabla_nacimientos$Freq),
      HiPorc = 100.0
    )
  )