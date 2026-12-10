# Dataset Description

## 1. Dataset Overview

The dataset is obtained from the Pump it Up: Data Mining the Water Table competition on DrivenData. It contains information about water pumps in Tanzania, including their geographical location, construction year, water quality, water quantity, management, and operational status.

The main objective is to predict the functionality status of water pumps.

## 2. Dataset Dimensions

| Description | Value |
|---|---:|
| Original number of rows | 59,400 |
| Original number of columns | 41 |
| Removed columns | 7 |
| Added columns | 2 |
| Final number of rows | 59,400 |
| Final number of columns | 36 |
| Missing values after cleaning | 0 |
| Duplicate rows | 0 |

## 3. Variables Description

| Variable | Data Type | Description |
|---|---|---|
| id | Integer | Unique water pump identifier |
| amount_tsh | Numeric | Total static head |
| date_recorded | Character | Date of data collection |
| gps_height | Integer | Altitude of the water pump |
| longitude | Numeric | Geographical longitude |
| latitude | Numeric | Geographical latitude |
| num_private | Integer | Number of private connections |
| basin | Character | Water basin |
| region | Character | Geographical region |
| region_code | Integer | Region identification code |
| district_code | Integer | District identification code |
| lga | Character | Local government area |
| ward | Character | Administrative ward |
| population | Integer | Population around the water point |
| public_meeting | Character | Whether a public meeting was held |
| scheme_management | Character | Water scheme management organization |
| permit | Character | Whether the water point has a permit |
| construction_year | Integer | Year the water pump was constructed |
| extraction_type | Character | Water extraction method |
| extraction_type_group | Character | Group of extraction methods |
| extraction_type_class | Character | Class of extraction methods |
| management | Character | Water point management type |
| management_group | Character | Management category |
| payment | Character | Water payment method |
| payment_type | Character | Payment category |
| water_quality | Character | Quality of the water |
| quality_group | Character | Water quality category |
| quantity | Character | Available water quantity |
| source | Character | Water source |
| source_type | Character | Type of water source |
| source_class | Character | Class of water source |
| waterpoint_type | Character | Type of water point |
| waterpoint_type_group | Character | Water point category |
| status_group | Character | Functionality status of the water pump |
| year_known | Logical | Indicates whether the original construction year is available and consistent |
| pump_age | Numeric | Age of the water pump at the time of data collection |

## 4. Target Variable

The target variable is `status_group`, which contains three classes:

| Class | Count | Percentage |
|---|---:|---:|
| Functional | 32,259 | 54.31% |
| Functional needs repair | 4,317 | 7.27% |
| Non functional | 22,824 | 38.42% |
| Total | 59,400 | 100% |

The target variable is used for the classification task. Its distribution remained unchanged after data cleaning.

## 5. Derived Variables

Two new variables were created during data preparation:

- **year_known:** A logical variable indicating whether the original construction year is available and consistent with the recorded date. It is FALSE for missing construction years and inconsistent negative pump ages.
- **pump_age:** The difference between the recorded year and the construction year. Invalid negative ages were replaced using the median age of pumps with known and consistent construction years.

## 6. Dataset Source

DrivenData — Pump it Up: Data Mining the Water Table.

https://www.drivendata.org/competitions/7/pump-it-up-data-mining-the-water-table/
