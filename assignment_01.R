library(ggplot2)
library(dplyr)
library(terra)

# Load the dataset
r <- rast("Data/array.nc")
f <- read.table("Data/file.txt", header = TRUE)

r

head(f)

# Merge date in single time column
f <- f %>%
  mutate(time = as.Date(paste(Year, Mon, Day, sep = "-"))) %>%
  select(-Year, -Mon, -Day)

head(f)

# Plot the data
f_plot <- ggplot(f) +
    geom_line(aes(x = time, y = Qobs_0000000398, color = "Observed")) +
    geom_line(aes(x = time, y = Qsim_0000000398, color = "Simulated")) +
    labs(x = "Date", y = "Discharge (m³/s)", title = "Observed vs Simulated Discharge") +
    theme_gray() +
    scale_color_manual(values = c("Observed" = "darkgreen", "Simulated" = "purple")) +
    theme(plot.title = element_text(hjust = 0.5, size = 20, face = "bold", margin = margin(b = 10)))

print(f_plot)

# Save the plot
ggsave("discharge_plot.pdf", plot = f_plot)

# Plot NC data
pdf("rainfall_plot.pdf", width = 10, height = 7.5)
plot(r[[1]], main = "Rainfall (mm)",
    xlab = "Longitude", ylab = "Latitude",
    col = hcl.colors(100, "YlGnBu"),
    plg = list(title = "[mm]"))
dev.off()
