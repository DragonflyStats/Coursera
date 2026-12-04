library(ggplot2)
library(readr)

popular_languages %>%
  mutate(
    Salary_Num = parse_number(`Average Annual Salary`),
    Language = reorder(Language, Salary_Num)
  ) %>%
  ggplot(aes(x = Language, y = Salary_Num)) +
  geom_col(fill = "#1f78b4") +
  geom_text(aes(label = `Average Annual Salary`), hjust = -0.1, size = 3.5) +
  coord_flip() +
  scale_y_continuous(labels = scales::dollar_format(), expand = expansion(mult = c(0, 0.18))) +
  labs(
    title = "Average Annual Salary by Programming Language",
    x = NULL,
    y = "Average Annual Salary (USD)"
  ) +
  theme_minimal(base_size = 12)