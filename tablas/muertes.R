library(dplyr)

tabla_muertes <-
  muertes %>%
  mutate(anio = format(fecha_muerte, "%Y")) %>%
  count(anio, name = "Freq") %>%
  mutate(
    Fi = cumsum(Freq),
    hi = round(Freq / sum(Freq), 3),
    Hi = round(Fi / sum(Freq), 3),
    hiPorc = round((Freq / sum(Freq)) * 100, 1),
    HiPorc = round((Fi / sum(Freq)) * 100, 1)
  )

tabla_muertes <-
  bind_rows(
    tabla_muertes,
    tibble(
      anio = "Total",
      Freq = sum(tabla_muertes$Freq),
      Fi = NA,
      hi = 1.000,
      Hi = NA,
      hiPorc = 100.0,
      HiPorc = NA
    )
  )