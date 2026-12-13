library(tidyverse)
library(nycflights13)

# Summarise delays per airline
delays_by_airline <- flights |>
  filter(!is.na(dep_delay)) |>
  group_by(carrier) |>
  summarise(
    flights = n(),
    avg_dep_delay = mean(dep_delay),
    pct_delayed_15 = mean(dep_delay > 15) * 100
  ) |>
  left_join(airlines, by = "carrier") |>
  arrange(desc(avg_dep_delay))

print(delays_by_airline)

# Bar chart
p <- ggplot(delays_by_airline,
            aes(x = reorder(name, avg_dep_delay), y = avg_dep_delay)) +
  geom_col(fill = "steelblue") +
  coord_flip() +
  labs(
    title = "Average Departure Delay by Airline (NYC, 2013)",
    x = NULL,
    y = "Average departure delay (minutes)"
  ) +
  theme_minimal()

print(p)

# Save the chart and the table
ggsave("output/avg_delay_by_airline.png", p, width = 8, height = 6)
write_csv(delays_by_airline, "output/delays_by_airline.csv")