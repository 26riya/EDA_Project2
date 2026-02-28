# plot3.R

library(ggplot2)

# Read data
NEI <- readRDS("summarySCC_PM25.rds")

# Subset Baltimore
baltimore <- subset(NEI, fips == "24510")

# Create plot object
p <- ggplot(baltimore, aes(x = factor(year), y = Emissions, fill = type)) +
  geom_bar(stat = "summary", fun = "sum", position = "dodge") +
  labs(title = "Baltimore Emissions by Source Type",
       x = "Year",
       y = "Total Emissions (tons)") +
  theme_minimal()

# Open PNG device
png("plot3.png", width = 480, height = 480)

# Print plot
print(p)

# Close device
dev.off()