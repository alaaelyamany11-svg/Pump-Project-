# Read data
pump <- read.csv("data/pump_data.csv", na.strings = "")

dim(pump)
names(pump)
str(pump)
head(pump)

# Missing values
colSums(is.na(pump))
colSums(is.na(pump)) / nrow(pump) * 100
sum(is.na(pump))

# Check duplicates
sum(duplicated(pump))
sum(duplicated(pump$id))

# Unique values
sapply(pump, function(x) length(unique(x)))

# Check zeros
sum(pump$construction_year == 0, na.rm = TRUE)
sum(pump$longitude == 0, na.rm = TRUE)
sum(pump$gps_height == 0, na.rm = TRUE)

# Check redundant columns
identical(pump$quantity, pump$quantity_group)

# Remove unnecessary columns
pump$recorded_by <- NULL
pump$wpt_name <- NULL
pump$subvillage <- NULL
pump$scheme_name <- NULL
pump$quantity_group <- NULL

dim(pump)
sum(is.na(pump))

# Construction year distribution
hist(pump$construction_year[pump$construction_year != 0],
     main = "Construction Year Distribution",
     xlab = "Construction Year",
     col = "lightblue")

# Handle missing construction years
pump$year_known <- pump$construction_year != 0

pump$construction_year[pump$construction_year == 0] <- NA

median_year <- median(pump$construction_year, na.rm = TRUE)
median_year

pump$construction_year[is.na(pump$construction_year)] <- median_year

table(pump$year_known)

# Handle missing location
missing_location <- pump$longitude == 0

pump$longitude[missing_location] <- NA
pump$latitude[missing_location] <- NA

for (r in unique(pump$region)) {

  region_rows <- pump$region == r

  median_long <- median(pump$longitude[region_rows], na.rm = TRUE)
  median_lat <- median(pump$latitude[region_rows], na.rm = TRUE)

  pump$longitude[region_rows & is.na(pump$longitude)] <- median_long
  pump$latitude[region_rows & is.na(pump$latitude)] <- median_lat
}

sum(missing_location)

# Handle categorical missing values
pump$public_meeting[is.na(pump$public_meeting)] <- "unknown"

pump$scheme_management[is.na(pump$scheme_management)] <- "unknown"

pump$permit[is.na(pump$permit)] <- "unknown"

# Clean installer and funder
pump$installer <- tolower(trimws(pump$installer))
pump$funder <- tolower(trimws(pump$funder))

pump$installer[is.na(pump$installer) |
               pump$installer == "" |
               pump$installer == "0"] <- "unknown"

pump$funder[is.na(pump$funder) |
            pump$funder == "" |
            pump$funder == "0"] <- "unknown"

length(unique(pump$installer))
length(unique(pump$funder))

# Keep top 15 installers
top_installers <- names(sort(table(
  pump$installer[!pump$installer %in% c("unknown", "other")]
), decreasing = TRUE))[1:15]

pump$installer[!pump$installer %in%
               c(top_installers, "unknown")] <- "other"

# Keep top 15 funders
top_funders <- names(sort(table(
  pump$funder[!pump$funder %in% c("unknown", "other")]
), decreasing = TRUE))[1:15]

pump$funder[!pump$funder %in%
            c(top_funders, "unknown")] <- "other"

table(pump$installer)
table(pump$funder)

length(unique(pump$installer))
length(unique(pump$funder))

# Calculate pump age
recorded_year <- as.numeric(substr(pump$date_recorded, 1, 4))

pump$pump_age <- recorded_year - pump$construction_year

summary(pump$pump_age)
sum(pump$pump_age < 0)

# Check negative ages
pump[pump$pump_age < 0,
     c("id", "date_recorded", "construction_year",
       "pump_age", "year_known")]

# Handle negative ages
invalid_age <- pump$pump_age < 0
pump$year_known[invalid_age] <- FALSE

median_age <- median(pump$pump_age[pump$year_known])
median_age

pump$pump_age[invalid_age] <- median_age

pump$construction_year[invalid_age] <-
  recorded_year[invalid_age] - median_age

# Final check
dim(pump)
colSums(is.na(pump))
sum(is.na(pump))

sum(duplicated(pump))
sum(duplicated(pump$id))

sum(pump$construction_year == 0)
sum(pump$longitude == 0)
sum(pump$pump_age < 0)

summary(pump$pump_age)
table(pump$status_group)
table(pump$year_known)

# Save clean data
write.csv(pump, "data/pump_clean.csv", row.names = FALSE)
getwd()
