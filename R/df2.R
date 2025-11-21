df2 = data %>%
  group_by(País) %>%
  summarise(Categoría)
