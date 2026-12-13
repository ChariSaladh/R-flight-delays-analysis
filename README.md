# NYC Flight Delays Analysis (2013)

Exploratory analysis of **336,776 flights** departing New York City (JFK, LGA, EWR) in 2013, built in R with the tidyverse and published as an R Markdown report.

**[View the live report](https://charisaladh.github.io/R-flight-delays-analysis/)**

## Questions answered

- Which airlines have the longest departure delays?
- How do delays change by hour of day and by month?
- Which NYC airport and which destinations are the worst?
- How much do visibility and rain affect delays?

## Key findings

- **Airlines:** Frontier and ExpressJet were the worst (about 20 min average departure delay). US Airways was the best (about 4 min).
- **Time of day:** Delays build through the day, from under 1 minute at 5am to about 24-25 minutes in the evening.
- **Seasons:** June and July were the worst months (about 21 min). September to November were the best (about 5-6 min).
- **Airports:** Newark (EWR) averaged about 15 min, JFK about 12 and LaGuardia about 10.
- **Destinations:** Richmond (RIC) had the worst average arrival delay (about 20 min) among destinations with at least 1,000 flights.
- **Weather:** Visibility under 1 mile averaged about 30 min delay against 11 min in clear conditions. Heavier rain averaged about 41 min against 11 min with no rain.

![Average delay by airline](output/avg_delay_by_airline.png)

![Average delay by hour](output/delay_by_hour.png)

## Tools

R, RStudio, tidyverse (dplyr, ggplot2), R Markdown, `nycflights13` dataset, GitHub Pages.

## Project structure

```
flight-delays-analysis/
├── scripts/      # 01_explore.R to 05_weather.R
├── output/       # charts (.png) and summary tables (.csv)
├── docs/         # published HTML report (index.html)
├── report.Rmd    # full report source
└── flight-delays-analysis.Rproj
```

## How to run

1. Clone the repo and open `flight-delays-analysis.Rproj` in RStudio.
2. Install packages: `install.packages(c("tidyverse", "nycflights13", "rmarkdown"))`
3. Run the scripts in `scripts/` in order, or knit `report.Rmd`.

## Author

Chari
