# plot6.R

library(ggplot2)

# Read data
NEI <- readRDS("summarySCC_PM25.rds")

# Subset motor vehicle emissions for Baltimore and LA
motor <- subset(NEI,
                type == "ON-ROAD" &
                  fips %in% c("24510", "06037"))

# Create city label
motor$city <- ifelse(motor$fips == "24510",
                     "Baltimore",
                     "Los Angeles")

# Create plot object
p <- ggplot(motor, aes(x = factor(year),
                       y = Emissions,
                       fill = city)) +
  geom_bar(stat = "summary",
           fun = "sum",
           position = "dodge") +
  labs(title = "Motor Vehicle Emissions: Baltimore vs Los Angeles",
       x = "Year",
       y = "Total Emissions (tons)") +
  theme_minimal()

# Open PNG device
png("plot6.png", width = 480, height = 480)

print(p)

dev.off()