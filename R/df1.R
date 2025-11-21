df1 = df %>%
  group_by(País) %>%
  summarise(Total = sum(`Ingreso ($)`))

