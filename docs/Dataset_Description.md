#  Dataset Description

## Dataset Overview

- **Dataset Name:** Pump it Up: Data Mining the Water Table
- **Source:** DrivenData
- **Country:** Tanzania
- **Original Dataset:** 59,400 rows and 41 columns
- **Cleaned Dataset:** 59,400 rows and 38 columns
- **Target Variable:** status_group
- **File Format:** CSV

## Dataset Files

- `pump_data.csv`: Original dataset.
- `pump_clean.csv`: Cleaned dataset used for further analysis.

## Variables Description

| Variable | Data Type | Description |
|---|---|---|
| id | Integer | Unique identifier for each water pump |
| amount_tsh | Numeric | Total static head |
| date_recorded | Character | Date when the data was recorded |
| funder | Categorical | Organization funding the water pump |
| gps_height | Integer | Altitude of the water pump in meters |
| installer | Categorical | Organization installing the water pump |
| longitude | Numeric | Geographical longitude |
| latitude | Numeric | Geographical latitude |
| num_private | Integer | Recorded numerical field with unspecified meaning |
| basin | Categorical | Water basin where the pump is located |
| region | Categorical | Geographical region |
| region_code | Integer | Region identification code |
| district_code | Integer | District identification code |
| lga | Categorical | Local government area |
| ward | Categorical | Administrative ward |
| population | Integer | Recorded population around the water point |
| public_meeting | Categorical | Whether a public meeting was held |
| scheme_management | Categorical | Organization managing the water scheme |
| permit | Categorical | Whether the water point has a permit |
| construction_year | Integer | Year when the water point was constructed |
| extraction_type | Categorical | Water extraction method |
| extraction_type_group | Categorical | Group of extraction methods |
| extraction_type_class | Categorical | General class of extraction methods |
| management | Categorical | Water point management method |
| management_group | Categorical | Group of management methods |
| payment | Categorical | Water payment method |
| payment_type | Categorical | Type of payment |
| water_quality | Categorical | Quality of the available water |
| quality_group | Categorical | General water quality category |
| quantity | Categorical | Quantity of available water |
| source | Categorical | Source of water |
| source_type | Categorical | Type of water source |
| source_class | Categorical | General classification of the water source |
| waterpoint_type | Categorical | Type of water point |
| waterpoint_type_group | Categorical | Group of water point types |
| status_group | Categorical | Operational status of the water pump |
| year_known | Logical | Indicates whether the original construction year is valid |
| pump_age | Numeric | Age of the pump at the time of recording |

## Target Variable Distribution

| Status | Number of Records | Percentage |
|---|---:|---:|
| Functional | 32,259 | 54.31% |
| Functional needs repair | 4,317 | 7.27% |
| Non functional | 22,824 | 38.42% |
| Total | 59,400 | 100% |

The target variable has an imbalanced distribution, with functional pumps representing the largest class and pumps requiring repair representing the smallest class.

## Derived Variables

Two new variables were created during data preparation:

- `year_known`: Identifies whether the construction year is based on valid original data or an estimated value.
- `pump_age`: Calculated by subtracting the construction year from the recorded year.

## Data Source

DrivenData — Pump it Up: Data Mining the Water Table

https://www.drivendata.org/competitions/7/pump-it-up-data-mining-the-water-table/
