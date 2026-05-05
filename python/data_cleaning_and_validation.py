# US Consumer Cards Risk Analytics Project
# Purpose: Clean, validate, and engineer risk features for consumer credit card risk analysis.
# Tools: Python, Pandas, NumPy

import pandas as pd
import numpy as np

df = pd.read_csv("Data/citi_consumer_cards_risk_raw_dataset.csv")
print(df.head())
print(df.info())
print(df.describe())

# -----------------------------
# DATA VALIDATION
# -----------------------------

print("\nMissing Values:\n")
print(df.isnull().sum())

print("\nDuplicate Rows:")
print(df.duplicated().sum())

print("\nInvalid Age (<18):")
print(df[df["age"] < 18])

print("\nInvalid Age (>80):")
print(df[df["age"] > 80])

print("\nInvalid Credit Limit:")
print(df[df["credit_limit"] <= 0])

print("\nInvalid Income:")
print(df[df["annual_income"] <= 0])

# -----------------------------
# DATA CLEANING
# -----------------------------

print("\nRows before cleaning:", len(df))

# 1. Remove duplicate rows
df = df.drop_duplicates()

# 2. Fix invalid age instead of deleting rows
df.loc[df["age"] < 18, "age"] = 18
df.loc[df["age"] > 80, "age"] = 80

# 3. Fix invalid credit limit instead of deleting rows
df.loc[df["credit_limit"] <= 0, "credit_limit"] = df["credit_limit"].median()

# 4. Fix invalid income instead of deleting rows
df.loc[df["annual_income"] <= 0, "annual_income"] = df["annual_income"].median()

# 5. Fill missing values
df["annual_income"] = df["annual_income"].fillna(df["annual_income"].median())
df["credit_score"] = df["credit_score"].fillna(df["credit_score"].median())
df["employment_status"] = df["employment_status"].fillna("Unknown")
df["last_payment_amount"] = df["last_payment_amount"].fillna(0)

print("Rows after cleaning:", len(df))

print("\nRows before feature engineering:", len(df))

# -----------------------------
# STEP 4: FEATURE ENGINEERING
# -----------------------------

# 1. Utilization Ratio
df["utilization_ratio"] = df["current_balance"] / df["credit_limit"]

# 2. Payment Ratio
df["payment_ratio"] = df["last_payment_amount"] / df["payment_due"].replace(0, 1)

# 3. High Utilization Flag
df["high_utilization_flag"] = np.where(df["utilization_ratio"] > 0.8, 1, 0)

# 4. Payment Risk Flag
df["payment_risk_flag"] = np.where(
    (df["days_past_due"] >= 30) | (df["missed_payments_6m"] >= 3),
    1,
    0
)

# 5. Final Risk Band
df["risk_band"] = np.where(
    (df["high_utilization_flag"] == 1) | (df["payment_risk_flag"] == 1),
    "High Risk",
    np.where(
        df["utilization_ratio"] > 0.5,
        "Medium Risk",
        "Low Risk"
    )
)


# 6. High-Risk Customer Flag
df["high_risk_customer_flag"] = np.where(df["risk_band"] == "High Risk", 1, 0)

print("\nFeature Engineering Completed!")

print("\nRisk Band Distribution:")
print(df["risk_band"].value_counts())

print("\nAverage Utilization:")
print(df["utilization_ratio"].mean())

print("\nDefault Rate:")
print(df["default_flag"].mean())

# -----------------------------
# ADDITIONAL SEGMENTATION
# -----------------------------

df["age_group"] = pd.cut(
    df["age"],
    bins=[17, 25, 35, 45, 55, 65, 80],
    labels=["18-25", "26-35", "36-45", "46-55", "56-65", "66-80"]
)

df["income_band"] = pd.cut(
    df["annual_income"],
    bins=[0, 35000, 60000, 90000, 130000, 250000],
    labels=["Low", "Lower-Mid", "Mid", "Upper-Mid", "High"]
)

df["credit_limit_band"] = pd.cut(
    df["credit_limit"],
    bins=[0, 5000, 15000, 30000, 50000, 100000],
    labels=["Very Low", "Low", "Medium", "High", "Premium"]
)

print("\nSegmentation columns added successfully!")

# -----------------------------
# DATA QUALITY SUMMARY 
# -----------------------------

data_quality_summary = {
    "total_rows_after_cleaning": len(df),
    "missing_values_after_cleaning": df.isnull().sum().sum(),
    "duplicate_rows_after_cleaning": df.duplicated().sum(),
    "invalid_age_after_cleaning": len(df[(df["age"] < 18) | (df["age"] > 80)]),
    "invalid_credit_limit_after_cleaning": len(df[df["credit_limit"] <= 0]),
    "invalid_income_after_cleaning": len(df[df["annual_income"] <= 0])
}

print("\nData Quality Summary:")
print(data_quality_summary)

# -----------------------------
# SAVE FILE 
# -----------------------------

df.to_csv("Data/cleaned_citi_cards_risk_data.csv", index=False)

print("\nFinal cleaned dataset saved successfully!")