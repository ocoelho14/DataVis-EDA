data(CO2)
library(ggplot2)
library(tidyr)
library(dplyr)

plt <- ggplot(CO2, aes(x = conc, y = uptake, color = Type)) +
  geom_point() +
  geom_smooth(se = FALSE) +
  labs(
    title = "CO2 Uptake vs CO2 Concentration",
    x = "CO2 concentration (conc)",
    y = "CO2 uptake",
    color = "Region"
  )

print(plt)