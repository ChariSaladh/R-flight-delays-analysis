library(tidyverse)
library(nycflights13)

# Delay by hour of day
by_hour <- flights |>
  filter(!is.na(dep_delay), hour >= 5) |>
  group_by(hour) |>
  summarise(avg_dep_delay = mean(dep_delay), flights = n())

p_hour <- ggplot(by_hour, aes(x = hour, y = avg_dep_delay)) +
  geom_line(colour = "steelblue", linewidth = 1) +
  geom_point(colour = "steelblue", size = 2) +
  labs(
    title = "Average Departure Delay by Hour of Day",
    subtitle = "Delays build up through the day",
    x = "Scheduled departure hour",
    y = "Average delay (minutes)"
  ) +
  theme_minimal()

# Delay by month
by_month <- flights |>
  filter(!is.na(dep_delay)) |>
  group_by(month) |>
  summarise(avg_dep_delay = mean(dep_delay), flights = n()) |>
  mutate(month_name = factor(month.abb[month], levels = month.abb))

p_month <- ggplot(by_month, aes(x = month_name, y = avg_dep_delay)) +
  geom_col(fill = "steelblue") +
  labs(
    title = "Average Departure Delay by Month",
    x = NULL,
    y = "Average delay (minutes)"
  ) +
  theme_minimal()

# Show and save both
print(p_hour)
print(p_month)
ggsave("output/delay_by_hour.png", p_hour, width = 8, height = 5)
ggsave("output/delay_by_month.png", p_month, width = 8, height = 5)