# plot5.R

# Read data
NEI <- readRDS("summarySCC_PM25.rds")

# Subset Baltimore motor vehicle emissions
baltimore_motor <- subset(NEI,
                          fips == "24510" & type == "ON-ROAD")

# Aggregate by year
totals <- tapply(baltimore_motor$Emissions,
                 baltimore_motor$year,
                 sum)

# Open PNG device
png("plot5.png", width = 480, height = 480)

# Create barplot
barplot(totals,
        main = "Motor Vehicle Emissions in Baltimore",
        xlab = "Year",
        ylab = "Total Emissions (tons)",
        col = "purple")

# Close device
dev.off()