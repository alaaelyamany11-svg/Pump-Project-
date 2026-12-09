
# ==========================================
# Rama - EDA and Hypothesis Testing
# ==========================================

# Read cleaned dataset
pump <- read.csv("data/pump_clean.csv")

# Explore the dataset
dim(pump)
names(pump)
str(pump)
head(pump)

# Check status groups
table(pump$status_group)

# Check important variables
summary(pump$pump_age)
summary(pump$gps_height)

# Check missing values
colSums(is.na(pump))

# Check zero GPS heights
sum(pump$gps_height == 0)


# ==========================================
# Chart 1: Pump Age by Status Group
# ==========================================

known_pumps <- pump[pump$year_known == TRUE, ]

boxplot(pump_age ~ status_group,
        data = known_pumps,
        main = "Pump Age by Status Group",
        xlab = "Pump Status",
        ylab = "Pump Age (Years)",
        col = c("lightgreen", "lightyellow", "lightcoral"),
        las = 2)


# ==========================================
# Chart 2: Pump Age Distribution
# ==========================================


hist(known_pumps$pump_age,
     main = "Distribution of Pump Age",
     xlab = "Pump Age (Years)",
     ylab = "Density",
     col = "lightblue",
     breaks = 20,
     freq = FALSE)

lines(density(known_pumps$pump_age),
      col = "red",
      lwd = 2)

# ==========================================
# Chart 3: GPS Height Distribution
# ==========================================

known_height <- pump[pump$gps_height != 0, ]

hist(known_height$gps_height,
     main = "Distribution of GPS Height",
     xlab = "GPS Height",
     ylab = "Density",
     col = "lightgreen",
     breaks = 20,
     freq = FALSE)

lines(density(known_height$gps_height),
      col = "red",
      lwd = 2)


# ==========================================
# Chart 4: GPS Height by Status Group
# ==========================================

boxplot(gps_height ~ status_group,
        data = known_height,
        main = "GPS Height by Status Group",
        xlab = "Pump Status",
        ylab = "GPS Height",
        col = c("lightgreen", "lightyellow", "lightcoral"),
        las = 2)

# ==========================================
# Chart 5: Geographic Distribution by Status
# ==========================================

plot(pump$longitude,
     pump$latitude,
     col = as.factor(pump$status_group),
     pch = 16,
     main = "Geographic Distribution of Pump Status",
     xlab = "Longitude",
     ylab = "Latitude")

legend("topright",
       legend = levels(as.factor(pump$status_group)),
       col = 1:3,
       pch = 16,
       cex = 0.7)


# ==========================================
# H1: Pump Age and Functionality
# ==========================================

# Select pumps with known construction year
known_pumps <- pump[pump$year_known == TRUE, ]

# Functional pumps
fun_age <- known_pumps$pump_age[
  known_pumps$status_group == "functional"
]

# Non-functional pumps
non_age <- known_pumps$pump_age[
  known_pumps$status_group == "non functional"
]

# Check the number of observations
length(fun_age)
length(non_age)

# Compare mean ages
mean(fun_age)
mean(non_age)


# Independent Samples t-test

t.test(fun_age, non_age,
       var.equal = FALSE)

# Wilcoxon Rank Sum Test

wilcox.test(fun_age, non_age)

# ==========================================
# H2: GPS Height and Status Group
# ==========================================

# Remove zero GPS heights
height_data <- pump[pump$gps_height != 0, ]

# Check number of pumps in each group
table(height_data$status_group)

# Compare mean GPS height
aggregate(gps_height ~ status_group,
          data = height_data,
          mean)

# ANOVA test for GPS Height

height_result <- aov(gps_height ~ status_group,
                     data = height_data)

summary(height_result)

# ==========================================
# H3: Pump Age and Extraction Type
# ==========================================

# Use pumps with known construction year
age_extraction <- pump[pump$year_known == TRUE, ]

# Compare mean age by extraction type
aggregate(pump_age ~ extraction_type_class,
          data = age_extraction,
          mean)

# Check number of pumps in each type
table(age_extraction$extraction_type_class)

# H3: Pump Age by Extraction Type

boxplot(pump_age ~ extraction_type_class,
        data = age_extraction,
        main = "Pump Age by Extraction Type",
        xlab = "Extraction Type",
        ylab = "Pump Age (Years)",
        col = "lightblue",
        las = 2)

# ANOVA: Pump Age and Extraction Type

age_result <- aov(pump_age ~ extraction_type_class,
                  data = age_extraction)

summary(age_result)




