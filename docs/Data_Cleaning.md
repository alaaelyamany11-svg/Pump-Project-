# Data Cleaning and Preparation

## 1. Initial Data Inspection

The dataset was loaded using `read.csv()` and inspected using `dim()`, `names()`, `str()`, and `head()`.

The original dataset contained:

- 59,400 rows.
- 41 columns.
- 46,094 missing values.
- No duplicate rows or duplicate IDs.

Missing values, unique values, and zero values were checked before cleaning.

## 2. Column Removal

Seven columns were removed for the following reasons:

| Column | Reason for Removal |
|---|---|
| recorded_by | Contains only one unique value |
| wpt_name | Contains too many unique pump names |
| subvillage | High number of categories and missing values |
| scheme_name | Contains approximately 47.42% missing values |
| quantity_group | Identical to the quantity column |
| installer | High number of categories and missing values |
| funder | High number of categories and missing values |

After removing these columns, the dataset contained 34 columns and 10,267 missing values.

## 3. Handling Missing Values

### Construction Year

There were 20,709 records with a construction year equal to zero.

A histogram was used to examine the distribution of valid construction years. The distribution was negatively skewed, so the median was selected instead of the mean.

- Zero values were converted to NA.
- Missing values were replaced with the median construction year (2000).
- A logical variable called `year_known` was created to distinguish original valid years from estimated years.

### Geographical Location

There were 1,812 records with a longitude equal to zero.

Both longitude and latitude were treated as missing for these records. Missing coordinates were replaced with the median longitude and latitude of their corresponding region.

The resulting coordinates represent estimated locations rather than exact pump locations.

### Categorical Variables

Missing values in the following categorical variables were replaced with `"unknown"`:

| Variable | Missing Values Replaced |
|---|---:|
| public_meeting | 3,334 |
| scheme_management | 3,877 |
| permit | 3,056 |
| Total | 10,267 |

### GPS Height

There were 20,438 records with a GPS height equal to zero. These values were retained for further analysis rather than replaced with estimated heights.

## 4. Feature Engineering

Two new variables were created:

- **year_known:** Indicates whether the original construction year is available and consistent.
- **pump_age:** Calculated by subtracting the construction year from the year of data collection.

## 5. Handling Negative Pump Ages

After calculating pump age, nine records had negative ages because their construction years were later than their recorded years.

These records were handled as follows:

- Set `year_known` to FALSE.
- Calculate the median age using pumps with valid known construction years.
- Replace negative ages with the median age of 13 years.
- Adjust the corresponding construction years to maintain consistency with the recorded years.

The adjusted construction years are estimates.

After this step, no negative pump ages remained.

## 6. Final Data Validation

The cleaned dataset was checked for missing values, duplicate rows, duplicate IDs, invalid construction years, zero longitude values, and negative pump ages.

| Metric | Before Cleaning | After Cleaning |
|---|---:|---:|
| Number of rows | 59,400 | 59,400 |
| Number of columns | 41 | 36 |
| Missing values (NA) | 46,094 | 0 |
| Duplicate rows | 0 | 0 |
| Duplicate IDs | 0 | 0 |
| Zero construction years | 20,709 | 0 |
| Zero longitude values | 1,812 | 0 |
| Negative pump ages after age calculation | 9 | 0 |

### Construction Year Availability

| year_known | Count |
|---|---:|
| TRUE | 38,682 |
| FALSE | 20,718 |

### Target Variable Distribution

| Status | Count |
|---|---:|
| Functional | 32,259 |
| Functional needs repair | 4,317 |
| Non functional | 22,824 |

The target variable distribution remained
