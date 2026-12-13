library(tidyverse)
library(nycflights13)

# Part A: compare the three NYC origin airports
by_origin <- flights |>
  filter(!is.na(dep_delay)) |>
  group_by(origin) |>
  summarise(
    flights = n(),
    avg_dep_delay = mean(dep_delay),
    pct_delayed_15 = mean(dep_delay > 15) * 100
  ) |>
  left_join(select(airports, faa, name), by = c("origin" = "faa"))

print(by_origin)

p_origin <- ggplot(by_origin, aes(x = reorder(name, avg_dep_delay), y = avg_dep_delay)) +
  geom_col(fill = "steelblue") +
  labs(
    title = "Average Departure Delay by NYC Airport",
    x = NULL,
    y = "Average delay (minutes)"
  ) +
  theme_minimal()

# Part B: 15 worst destinations (at least 1,000 flights)
by_dest <- flights |>
  filter(!is.na(arr_delay)) |>
  group_by(dest) |>
  summarise(flights = n(), avg_arr_delay = mean(arr_delay)) |>
  filter(flights >= 1000) |>
  left_join(select(airports, faa, name), by = c("dest" = "faa")) |>
  mutate(name = coalesce(name, dest)) |>
  slice_max(avg_arr_delay, n = 15)

print(by_dest)

p_dest <- ggplot(by_dest, aes(x = reorder(name, avg_arr_delay), y = avg_arr_delay)) +
  geom_col(fill = "steelblue") +
  coord_flip() +
  labs(
    title = "15 Worst Destinations by Average Arrival Delay",
    subtitle = "Destinations with at least 1,000 flights from NYC",
    x = NULL,
    y = "Average arrival delay (minutes)"
  ) +
  theme_minimal()

# Show and save
print(p_origin)
print(p_dest)
ggsave("output/delay_by_origin.png", p_origin, width = 8, height = 4)
ggsave("output/worst_destinations.png", p_dest, width = 9, height = 6)
write_csv(by_dest, "output/worst_destinations.csv")