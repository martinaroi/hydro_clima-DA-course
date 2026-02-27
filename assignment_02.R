library(ggplot2)
library(dplyr)
library(terra)

# Load the dataset
r <- rast("Data/data_02/north_32bit.nc")
r_mean <- rast("Data/data_02/north_yr_mean.nc")

r

r_mean

# Get mean value for each year
yearly_means <- global(r_mean, "mean", na.rm = TRUE)$mean

# Find which year has min/max
min_year_idx <- which.min(yearly_means)
max_year_idx <- which.max(yearly_means)

# Get the corresponding dates
min_year <- time(r_mean)[min_year_idx]
max_year <- time(r_mean)[max_year_idx]

# Print results
cat("Year with minimum rainfall:\n")
print(min_year)
cat("Mean rainfall:", yearly_means[min_year_idx], "mm\n\n")

cat("Year with maximum rainfall:\n")
print(max_year)
cat("Mean rainfall:", yearly_means[max_year_idx], "mm\n")


# Plot NC data
pdf("rainfall_north.pdf", width = 10, height = 7.5)
plot(r[[1]], main = "Rainfall (mm)",
    xlab = "Longitude", ylab = "Latitude",
    col = hcl.colors(100, "YlGnBu", rev = TRUE),
    smooth = FALSE,
    plg = list(title = "[mm]"))
dev.off()
