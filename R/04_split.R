# 04_split.R - Sarah
# stringsAsFactors = TRUE makes the text columns factors
pump <- read.csv("data/pump_clean.csv", stringsAsFactors = TRUE)
dim(pump)

# keep the target and 15 predictors
pump <- pump[, c("status_group",
                 "pump_age", "gps_height", "longitude", "latitude",
                 "population", "region", "quantity", "extraction_type_class",
                 "waterpoint_type", "source_type", "quality_group",
                 "payment_type", "management_group", "public_meeting",
                 "permit")]
dim(pump)
str(pump)

# split 70/30
# set.seed so the split is the same every time and for everyone
set.seed(123)
ind <- sample(2, nrow(pump), prob = c(0.7, 0.3), replace = TRUE)
train.data <- pump[ind == 1, ]
test.data <- pump[ind == 2, ]

# rows and classes in each set
nrow(train.data)
nrow(test.data)
table(train.data$status_group)
table(test.data$status_group)
table(train.data$status_group) / nrow(train.data) * 100
table(test.data$status_group) / nrow(test.data) * 100