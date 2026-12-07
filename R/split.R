pump <- read.csv("pump_clean.csv")
dim(pump)
names(pump)

# keep the target and 15 predictors
# (no id, dates, names, or columns with too many levels)
pump <- pump[, c("status_group",
                 "pump_age", "gps_height", "longitude", "latitude",
                 "population", "region", "quantity", "extraction_type_class",
                 "waterpoint_type", "source_type", "quality_group",
                 "payment_type", "management_group", "public_meeting",
                 "permit")]
dim(pump)

# text columns become factors (categories)
pump$status_group          <- as.factor(pump$status_group)
pump$region                <- as.factor(pump$region)
pump$quantity              <- as.factor(pump$quantity)
pump$extraction_type_class <- as.factor(pump$extraction_type_class)
pump$waterpoint_type       <- as.factor(pump$waterpoint_type)
pump$source_type           <- as.factor(pump$source_type)
pump$quality_group         <- as.factor(pump$quality_group)
pump$payment_type          <- as.factor(pump$payment_type)
pump$management_group      <- as.factor(pump$management_group)
pump$public_meeting        <- as.factor(pump$public_meeting)
pump$permit                <- as.factor(pump$permit)
str(pump)

# split 70/30
set.seed(123)
ind <- sample(2, nrow(pump), prob = c(0.7, 0.3), replace = TRUE)
train.data <- pump[ind == 1, ]
test.data  <- pump[ind == 2, ]

nrow(train.data)
nrow(test.data)
table(train.data$status_group)
table(test.data$status_group)

# class percentages in each set
table(train.data$status_group) / nrow(train.data) * 100
table(test.data$status_group) / nrow(test.data) * 100

write.csv(train.data, "train_data.csv", row.names = FALSE)
write.csv(test.data,  "test_data.csv",  row.names = FALSE)