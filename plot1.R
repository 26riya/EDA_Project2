# plot1.R

# Read data
NEI <- readRDS("summarySCC_PM25.rds")

# Aggregate total emissions by year
totals <- tapply(NEI$Emissions, NEI$year, sum)

# Open PNG device
png("plot1.png", width = 480, height = 480)

# Create barplot
barplot(totals,
        main = "Total US PM2.5 Emissions",
        xlab = "Year",
        ylab = "Total Emissions (tons)",
        col = "steelblue")

# Close device
dev.off()