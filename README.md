# NHANES Depression Symptoms Analysis

## Project Overview

This project explores factors associated with depression symptoms among U.S. adults using publicly available data from the CDC's National Health and Nutrition Examination Survey (NHANES).

The analysis examines relationships between PHQ-9 depression symptom scores and demographic, socioeconomic, sleep, and physical activity characteristics.

## Tools & Technologies

- **Python:** Data cleaning, merging, and preparation
- **SQL (PostgreSQL):** Data exploration and summary queries
- **R:** Statistical analysis, multiple linear regression, and model diagnostics

## Data

The project uses data from the CDC's NHANES survey, including demographic, depression questionnaire, medical conditions, physical activity, and sleep questionnaire datasets.

The analysis includes 5,455 adult participants.

Source: [CDC National Health and Nutrition Examination Survey](https://www.cdc.gov/nchs/nhanes/)

## Analysis

1. Cleaned and combined multiple NHANES datasets using Python.
2. Imported the prepared dataset into PostgreSQL and used SQL queries to examine participant characteristics and patterns in depression symptom scores.
3. Conducted statistical analysis in R, including descriptive statistics, hypothesis testing, and multiple linear regression.
4. Evaluated model assumptions and regression diagnostics.

## Key Findings

- Depression symptom scores varied across age groups, with higher average scores among younger participants.
- Participants with lower household income relative to the poverty threshold tended to have higher average symptom scores.
- Sleep duration was associated with symptom scores, with higher averages among participants reporting shorter sleep.
- Several demographic and socioeconomic variables showed statistically significant associations with PHQ-9 scores in the regression analysis.

## Project Structure

```text
nhanes-depression-analysis/
├── README.md
├── notebooks/
│   └── Depression Data Cleaning.ipynb
├── sql/
│   └── depression_analysis (1).sql
└── R/
    └── Depression Statistical Analysis.ipynb
```

## Limitations

This is an observational analysis. The findings identify associations, not causal relationships. The regression analysis also uses complete cases, so participants with missing values in the model variables were excluded.

## Author

Recent Mathematics graduate interested in data analysis, statistics, and applied research.
