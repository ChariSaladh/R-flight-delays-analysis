library(tidyverse)
library(nycflights13)

# Join each flight to the weather at its origin airport at that hour
flights_weather <- flights |>
  filter(!is.na(dep_delay)) |>
  left_join(weather, by = c("origin", "time_hour")) |>
  filter(!is.na(visib), !is.na(precip))

# Chart 1: delay by visibility
by_visib <- flights_weather |>
  mutate(visib_group = cut(
    visib,
    breaks = c(-Inf, 1, 3, 6, 9, Inf),
    labels = c("Under 1 mi", "1-3 mi", "3-6 mi", "6-9 mi", "9+ mi")
  )) |>
  group_by(visib_group) |>
  summarise(avg_dep_delay = mean(dep_delay), flights = n())

print(by_visib)

p_visib <- ggplot(by_visib, aes(x = visib_group, y = avg_dep_delay)) +
  geom_col(fill = "steelblue") +
  labs(
    title = "Average Departure Delay by Visibility",
    subtitle = "Poor visibility means much longer delays",
    x = "Visibility",
    y = "Average delay (minutes)"
  ) +
  theme_minimal()

# Chart 2: delay by rainfall
by_precip <- flights_weather |>
  mutate(precip_group = case_when(
    precip == 0 ~ "No rain",
    precip < 0.1 ~ "Light rain",
    TRUE ~ "Heavier rain"
  )) |>
  mutate(precip_group = factor(precip_group,
                               levels = c("No rain", "Light rain", "Heavier rain"))) |>
  group_by(precip_group) |>
  summarise(avg_dep_delay = mean(dep_delay), flights = n())

print(by_precip)

p_precip <- ggplot(by_precip, aes(x = precip_group, y = avg_dep_delay)) +
  geom_col(fill = "steelblue") +
  labs(
    title = "Average Departure Delay by Rainfall",
    x = NULL,
    y = "Average delay (minutes)"
  ) +
  theme_minimal()

# Show and save
print(p_visib)
print(p_precip)
ggsave("output/delay_by_visibility.png", p_visib, width = 8, height = 5)
ggsave("output/delay_by_rainfall.png", p_precip, width = 8, height = 5)