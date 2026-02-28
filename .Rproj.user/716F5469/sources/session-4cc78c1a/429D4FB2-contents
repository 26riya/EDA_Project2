# plot4.R

# Read data
NEI <- readRDS("summarySCC_PM25.rds")
SCC <- readRDS("Source_Classification_Code.rds")

# Find coal-related sources
coal_sources <- SCC[grepl("coal", SCC$Short.Name, ignore.case = TRUE), ]

# Merge with emissions data
coal_data <- merge(NEI, coal_sources, by = "SCC")

# Aggregate by year
totals <- tapply(coal_data$Emissions, coal_data$year, sum)

# Open PNG device
png("plot4.png", width = 480, height = 480)

# Create barplot
barplot(totals,
        main = "US Coal Combustion Emissions",
        xlab = "Year",
        ylab = "Total Emissions (tons)",
        col = "gray")

# Close device
dev.off()