data(CO2)
library(ggplot2)
library(tidyr)
library(dplyr)

plt <- ggplot(CO2, aes(x = conc, y = uptake, color = Type)) +
  geom_point(alpha = 0.6) +
  geom_smooth(se = FALSE) +
  facet_wrap(~ Treatment) +
  labs(
    title = "Cold Stress and CO2 Responsiveness in Grass Plants",
    subtitle = "Chilled plants show a flatter uptake response as CO2 concentration increases",
    x = "CO2 concentration (conc)",
    y = "CO2 uptake",
    color = "Region"
  )

print(plt)