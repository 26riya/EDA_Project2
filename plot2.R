# plot2.R

# Read data
NEI <- readRDS("summarySCC_PM25.rds")

# Subset Baltimore (fips 24510)
baltimore <- subset(NEI, fips == "24510")

# Aggregate total emissions by year
totals <- tapply(baltimore$Emissions, baltimore$year, sum)

# Open PNG device
png("plot2.png", width = 480, height = 480)

# Create barplot
barplot(totals,
        main = "Total PM2.5 Emissions in Baltimore",
        xlab = "Year",
        ylab = "Total Emissions (tons)",
        col = "tomato")

# Close device
dev.off()