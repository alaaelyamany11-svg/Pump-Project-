# Tanzania Water Pump Functionality Prediction

## Project Overview

This project analyzes water pump data from Tanzania to understand the factors associated with pump functionality and predict the operational status of water pumps using data analytics and machine learning techniques in R.

The project follows the Big Data Analytics lifecycle, covering data preparation, exploratory data analysis, hypothesis testing, classification, clustering, and model evaluation.

## Dataset

The dataset is obtained from the **Pump it Up: Data Mining the Water Table** competition on DrivenData.

- Original dataset: 59,400 rows and 41 columns.
- Removed columns: 7.
- Added features: 2 (`year_known` and `pump_age`).
- Cleaned dataset: 59,400 rows and 36 columns.
- Missing values after cleaning: 0.
- Target variable: `status_group`.

The target variable contains three classes:

- Functional: 54.31%
- Functional needs repair: 7.27%
- Non functional: 38.42%

## Project Structure

```text
Pump-Project/
│
├── data/
│   ├── pump_data.csv
│   └── pump_clean.csv
│
├── R/
│   ├── cleaningdata.R
│   ├── 02_eda.R
│   ├── 03_hypothesis.R
│   ├── 04_split.R
│   ├── 05_tree.R
│   ├── 06_naive_bayes.R
│   ├── 07_kmeans.R
│   ├── test_all.R
│   └── test_tree.R
│
├── plots/
│   └── Generated visualizations
│
├── output/
│   └── Analysis and model results
│
├── docs/
│   └── Project documentation
│
├── README.md
└── Pump-Project-.Rproj
```

## Project Stages

1. **Data Cleaning and Preparation:** Handling missing values, removing unnecessary columns, correcting invalid values, and creating new features.
2. **Exploratory Data Analysis (EDA):** Exploring pump functionality and relationships between variables using visualizations.
3. **Hypothesis Testing:** Investigating relationships involving pump age, GPS height, extraction type, and functionality status using Welch's t-test, Welch ANOVA, and Games-Howell post-hoc tests.
4. **Classification:** Applying Decision Tree and Naive Bayes classification techniques.
5. **Clustering:** Applying K-means clustering to identify patterns in the pump data.
6. **Model Evaluation:** Evaluating and interpreting the analytical and model results using appropriate evaluation measures.

## Tools and Technologies

- R
- RStudio
- Git
- GitHub
- R packages:
  - `e1071` for Naive Bayes classification.
  - `car` for Levene's Test.
  - `rstatix` for Games-Howell post-hoc testing.

## Project Status

The project covers all major stages of the Big Data Analytics lifecycle:

- Data cleaning and preparation.
- Exploratory data analysis.
- Hypothesis testing.
- Train/test data preparation.
- Decision Tree and Naive Bayes classification.
- K-means clustering.
- Model evaluation and interpretation.
- Project documentation.
- Automated testing of the included project components.

### Model Results

- Naive Bayes accuracy: 70.06%.
- Decision Tree: Evaluated using a confusion matrix and accuracy.
- K-means: Generated 3 clusters.

All included project tests completed successfully.

## Dataset Source

DrivenData — [Pump it Up: Data Mining the Water Table](https://www.drivendata.org/competitions/7/pump-it-up-data-mining-the-water-table/)