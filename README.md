# Credit Risk 

An exploratory credit risk analysis identifying which applicant characteristics are most predictive of serious delinquency, using Weight of Evidence (WOE) and Information Value (IV) - standard techniques in credit scoring and risk modeling.

Built in R using the Kaggle "Credit Card Approval Prediction" dataset.

---

## Project Overview# Credit Risk Assessment

An exploratory credit risk analysis identifying which applicant characteristics are most predictive of serious delinquency, using Weight of Evidence (WOE) and Information Value (IV) - standard techniques in credit scoring and risk modeling.

Built in R using the Kaggle "Credit Card Approval Prediction" dataset.

---

## Project Overview

Credit card issuers need to know, before extending credit, which applicant characteristics are associated with a higher risk of default. This project builds that risk picture from two linked datasets: static applicant information, and a monthly repayment history per account.

**Core questions this project answers:**
- What share of clients become seriously delinquent within a 24-month window?
- Which applicant characteristics (income, occupation, housing, family status, age, employment length, etc.) carry the strongest signal for predicting that outcome?
- How do these risk factors compare to one another in predictive strength?

---

## Data

Two raw CSV files from the Kaggle Credit Card Approval Prediction dataset:

| File | Description |
|---|---|
| `application_record.csv` | One row per applicant - demographic and financial attributes (income, occupation, education, family status, housing type, etc.) |
| `credit_record.csv` | Monthly repayment status per account (`STATUS`), tracked relative to each account's own timeline via `MONTHS_BALANCE` |

---

## Methodology

### 1. Defining the target variable
`credit_record.csv` reports a `STATUS` code per client per month, indicating how overdue that month's payment was. Statuses of **2 through 5** (60+ days overdue and beyond) were treated as **seriously delinquent**.

For each client, the last 24 months of records (`MONTHS_BALANCE >= -24`) were checked, and a client was labeled `ever_bad = 1` if they were seriously delinquent in **any** of those months, and `0` otherwise. This produces a single binary risk label per client.

### 2. Joining applicant data to the risk label
The applicant-level data (`application_record.csv`) was joined to each client's `ever_bad` label by `ID`, producing one analysis-ready row per client with both their characteristics and their outcome.

### 3. Weight of Evidence (WOE) and Information Value (IV)
Using the `Information` package, WOE and IV were computed across the applicant variables to quantify how strongly each one separates "bad" clients from "good" clients:

- **WOE** measures, for each category within a variable (e.g., each education level), how the proportion of bad clients in that category compares to the overall population - a way of encoding risk signal per category.
- **IV** aggregates WOE across all categories of a variable into a single score, summarizing that variable's overall predictive strength.

Variables examined include: gender, education type, income type and amount, housing type, number of children, car and property ownership, occupation type, family size, age (`DAYS_BIRTH`), and length of employment (`DAYS_EMPLOYED`).

### 4. Visualization
Bar charts, WOE plots, and a gender x education tile plot were built with `ggplot2` to compare risk patterns visually across categories.

---

## Files

- `analysis.R` - data loading, target variable construction (`ever_bad`), and the applicant/credit-record join
- `EDA.R` - WOE/IV computation and exploratory analysis across applicant variables
- `graphs.R` - supporting visualizations
- `application_record.csv`, `credit_record.csv` - source data

---

## Tools

- **R** - `dplyr`, `data.table` (data manipulation and the delinquency-flagging join)
- **Information** - WOE and IV calculation
- **ggplot2** - visualization

---

## Notes & Next Steps

This project is exploratory - it identifies and ranks predictive risk factors but does not yet fit a classification model. `MONTHS_BALANCE` is relative to each client's own account history rather than a shared calendar timeline, which makes this dataset better suited to **survival analysis** (time-to-delinquency, using Cox proportional hazards or similar) than to standard time-series methods. A natural next step is building on this same target variable and data structure to model *time until* delinquency, rather than just whether it occurred.


Credit card issuers need to know, before extending credit, which applicant characteristics are associated with a higher risk of default. This project builds that risk picture from two linked datasets: static applicant information, and a monthly repayment history per account.[README(1).md](https://github.com/user-attachments/files/31860299/README.1.md)

**Core questions this project answers:**
- What share of clients become seriously delinquent within a 24-month window?
- Which applicant characteristics (income, occupation, housing, family status, age, employment length, etc.) carry the strongest signal for predicting that outcome?
- How do these risk factors compare to one another in predictive strength?

---

## Data

Two raw CSV files from the Kaggle Credit Card Approval Prediction dataset:

| File | Description |
|---|---|
| `application_record.csv` | One row per applicant - demographic and financial attributes (income, occupation, education, family status, housing type, etc.) |
| `credit_record.csv` | Monthly repayment status per account (`STATUS`), tracked relative to each account's own timeline via `MONTHS_BALANCE` |

---

## Methodology

### 1. Defining the target variable
`credit_record.csv` reports a `STATUS` code per client per month, indicating how overdue that month's payment was. Statuses of **2 through 5** (60+ days overdue and beyond) were treated as **seriously delinquent**.

For each client, the last 24 months of records (`MONTHS_BALANCE >= -24`) were checked, and a client was labeled `ever_bad = 1` if they were seriously delinquent in **any** of those months, and `0` otherwise. This produces a single binary risk label per client.

### 2. Joining applicant data to the risk label
The applicant-level data (`application_record.csv`) was joined to each client's `ever_bad` label by `ID`, producing one analysis-ready row per client with both their characteristics and their outcome.

### 3. Weight of Evidence (WOE) and Information Value (IV)
Using the `Information` package, WOE and IV were computed across the applicant variables to quantify how strongly each one separates "bad" clients from "good" clients:

- **WOE** measures, for each category within a variable (e.g., each education level), how the proportion of bad clients in that category compares to the overall population - a way of encoding risk signal per category.
- **IV** aggregates WOE across all categories of a variable into a single score, summarizing that variable's overall predictive strength.

Variables examined include: gender, education type, income type and amount, housing type, number of children, car and property ownership, occupation type, family size, age (`DAYS_BIRTH`), and length of employment (`DAYS_EMPLOYED`).

### 4. Visualization
Bar charts, WOE plots, and a gender x education tile plot were built with `ggplot2` to compare risk patterns visually across categories.

---

## Files

- `analysis.R` - data loading, target variable construction (`ever_bad`), and the applicant/credit-record join
- `EDA.R` - WOE/IV computation and exploratory analysis across applicant variables
- `graphs.R` - supporting visualizations
- `application_record.csv`, `credit_record.csv` - source data

---

## Tools

- **R** - `dplyr`, `data.table` (data manipulation and the delinquency-flagging join)
- **Information** - WOE and IV calculation
- **ggplot2** - visualization

---

