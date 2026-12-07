#  Data Cleaning and Transformation

## 1. Data Inspection

The dataset was inspected using `dim()`, `names()`, `str()`, `head()`, and `is.na()`.

- Original dimensions: 59,400 rows and 41 columns.
- Missing values: 46,094.
- Duplicate rows: 0.
- Duplicate IDs: 0.

## 2. Column Removal

Five columns were removed:

| Column | Reason |
|---|---|
| recorded_by | Constant value |
| wpt_name | High cardinality |
| subvillage | High cardinality and other location variables are available |
| scheme_name | 47.42% missing values |
| quantity_group | Identical to quantity |

After removal, the dataset contained 36 columns and 17,557 missing values.

## 3. Missing and Invalid Values

| Variable | Affected Values | Treatment |
|---|---:|---|
| construction_year | 20,709 | Replaced zeros with median (2000) |
| longitude and latitude | 1,812 records | Replaced invalid coordinates with regional medians |
| public_meeting | 3,334 | Replaced NA with unknown |
| scheme_management | 3,877 | Replaced NA with unknown |
| permit | 3,056 | Replaced NA with unknown |
| installer | 3,655 NA values | Replaced with unknown |
| funder | 3,635 NA values | Replaced with unknown |
| gps_height | 20,438 zeros | Retained for separate analysis |

## 4. Categorical Data Cleaning

The installer and funder columns were cleaned by:

- Converting text to lowercase.
- Removing unnecessary spaces.
- Replacing missing, empty, and zero values with `unknown`.
- Keeping the top 15 known categories.
- Grouping remaining categories as `other`.

## 5. Feature Engineering

Two new variables were created:

- `year_known`: Indicates whether the original construction year was retained as valid.
- `pump_age`: Calculated as recorded year minus construction year.

Nine negative pump ages were detected and replaced with the median valid known age of 13 years. Their construction years were adjusted, and `year_known` was set to FALSE.

## 6. Final Validation

| Metric | Before | After |
|---|---:|---:|
| Rows | 59,400 | 59,400 |
| Columns | 41 | 38 |
| Missing values | 46,094 | 0 |
| Duplicate rows | 0 | 0 |
| Duplicate IDs | 0 | 0 |
| Zero construction years | 20,709 | 0 |
| Zero longitude values | 1,812 | 0 |

- Negative pump ages after cleaning: 0.
- Known construction years: 38,682.
- Estimated or corrected construction years: 20,718.
- No records were removed.
- The target variable remained unchanged.

## 7. Data Export

The cleaned dataset was saved using `write.csv()`.

- Original dataset: `data/pump_data.csv`
- Cleaned dataset: `data/pump_clean.csv`
- Cleaning script: `R/cleaningdata.R`

The cleaned dataset is prepared for further statistical analysis, visualization, classification, and clustering.
