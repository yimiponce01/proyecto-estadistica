## Estado del Animal

tabla_estado <- animales %>%
  count(estado, name = "Freq") %>%
  arrange(desc(Freq)) %>%
  mutate(
    hi = round(Freq / sum(Freq), 3),
    Hi = round(cumsum(hi), 3),
    HiPorc = round(Hi * 100, 1)
  )

tabla_estado <- bind_rows(
  tabla_estado,
  tibble(
    estado = "Total",
    Freq = sum(tabla_estado$Freq),
    hi = 1,
    Hi = 1,
    HiPorc = 100
  )
)