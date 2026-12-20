pump <- read.csv("data/pump_clean.csv")
print(dim(pump))

colors <- c("green", "lightblue", "red")

# Chart 1: Pump Functionality
status_count <- table(pump$status_group)

print(status_count)
print(status_count / sum(status_count) * 100)

barplot(status_count,
        col = colors,
        names.arg = c("Functional", "Needs repair", "Non-functional"),
        main = "Pump Functionality",
        ylab = "Number of Pumps")
# Chart 2: Status by Water Quantity

quantity_count <- table(pump$status_group, pump$quantity)

print(quantity_count)

print(table(pump$quantity, pump$status_group) /
        c(table(pump$quantity)) * 100)

barplot(quantity_count,
        col = colors,
        legend = TRUE,
        beside = TRUE,
        main = "Pump Status by Water Quantity",
        ylab = "Number of Pumps",
        ylim = c(0, 30000))

# Chart 3: Status by Extraction Type
extraction_count <- table(pump$status_group,
                          pump$extraction_type_class)

print(extraction_count)

print(table(pump$extraction_type_class, pump$status_group) /
        c(table(pump$extraction_type_class)) * 100)

barplot(extraction_count,
        col = colors,
        legend = TRUE,
        beside = TRUE,
        main = "Pump Status by Extraction Type",
        ylab = "Number of Pumps",
        ylim = c(0, 23000),
        las = 2)
# Chart 4: Status by Region
region_count <- table(pump$status_group, pump$region)

print(region_count)

print(table(pump$region, pump$status_group) /
        c(table(pump$region)) * 100)

barplot(region_count,
        col = colors,
        legend = TRUE,
        main = "Pump Status by Region",
        ylab = "Number of Pumps",
        ylim = c(0, 8000),
        las = 2)