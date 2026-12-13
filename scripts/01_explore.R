library(tidyverse)
library(nycflights13)

# Look at the main flights table
glimpse(flights)

# Look at the other tables we'll join later
glimpse(airlines)
glimpse(airports)

# How many flights and what period?
nrow(flights)
range(flights$year)