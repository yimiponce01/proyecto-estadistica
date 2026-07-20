## Sexo del Animal

tabla_sexo <- animales %>%
  mutate(
    sexo = ifelse(is.na(sexo) | sexo == "", "No especificado", sexo)
  ) %>%
  count(sexo, name = "Freq") %>%
  arrange(desc(Freq)) %>%
  mutate(
    hi = round(Freq / sum(Freq), 3),
    Hi = round(cumsum(hi), 3),
    HiPorc = round(Hi * 100, 1)
  )

tabla_sexo <- bind_rows(
  tabla_sexo,
  tibble(
    sexo = "Total",
    Freq = sum(tabla_sexo$Freq),
    hi = 1,
    Hi = 1,
    HiPorc = 100
  )
)