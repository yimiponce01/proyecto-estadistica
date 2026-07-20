## Estado de Incubación

tabla_incubacion <- incubacion %>%
  count(estado, name = "Freq") %>%
  arrange(desc(Freq)) %>%
  mutate(
    hi = round(Freq / sum(Freq), 3),
    Hi = round(cumsum(hi), 3),
    HiPorc = round(Hi * 100, 1)
  )

tabla_incubacion <- bind_rows(
  tabla_incubacion,
  tibble(
    estado = "Total",
    Freq = sum(tabla_incubacion$Freq),
    hi = 1,
    Hi = 1,
    HiPorc = 100
  )
)

## Pollitos Incubados

library(dplyr)

# Número de clases (Sturges)
k <- round(1 + 3.322 * log10(nrow(incubacion)))

# Histograma sin graficar
hist_incubacion <- hist(
  incubacion$huevos_incubados,
  breaks = k,
  plot = FALSE
)

tabla_pollitos_incubados <- tibble(
  Intervalo = paste0(
    head(hist_incubacion$breaks, -1),
    " - ",
    tail(hist_incubacion$breaks, -1)
  ),
  Freq = hist_incubacion$counts
) |>
  mutate(
    Fi = cumsum(Freq),
    hi = round(Freq / sum(Freq), 3),
    Hi = round(Fi / sum(Freq), 3),
    hiPorc = round((Freq / sum(Freq)) * 100, 2),
    HiPorc = round((Fi / sum(Freq)) * 100, 2)
  )

tabla_pollitos_incubados <- bind_rows(
  tabla_pollitos_incubados,
  tibble(
    Intervalo = "Total",
    Freq = sum(tabla_pollitos_incubados$Freq),
    Fi = max(tabla_pollitos_incubados$Fi),
    hi = 1.000,
    Hi = 1.000,
    hiPorc = 100.00,
    HiPorc = 100.00
  )
)