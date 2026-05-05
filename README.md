# Credit Risk & Default Behavior Analytics

## Overview
This project analyzes customer credit behavior to identify key drivers of default risk using a combination of SQL, Python, and Power BI.

The goal was to move beyond traditional credit scoring and understand how behavioral patterns such as utilization, repayment habits, and customer segmentation influence credit risk.

---

## Objective
- Identify key drivers of customer default risk  
- Build meaningful customer segments for risk analysis  
- Develop an end-to-end data pipeline from raw data to dashboard insights  
- Create business-ready insights for risk decision-making  

---

## Problem Statement
Traditional credit risk models rely heavily on credit scores, which often fail to capture real-world customer behavior.

This project aims to:
- Evaluate whether credit score alone is sufficient  
- Identify behavioral indicators of default risk  
- Provide actionable insights for improving risk assessment  

---

## Project Workflow

### 1. Data Collection
- Simulated consumer credit dataset (12,000+ records)
- Includes:
  - Customer demographics  
  - Credit scores  
  - Income levels  
  - Utilization ratios  
  - Payment history  

---

### 2. Data Cleaning & Preprocessing (Python)
- Removed duplicate records  
- Handled missing values using median imputation  
- Corrected invalid values (age, income, credit limit)  
- Standardized data formats  

---

### 3. Feature Engineering
Created key analytical features:
- Risk Band (High / Medium / Low)  
- Utilization Ratio  
- Payment Risk Flag  
- Income Band  
- Age Group  
- Credit Limit Band  

These features were used to improve segmentation and analysis.

---

### 4. SQL Analysis
Used SQL for:
- Data aggregation  
- Risk segmentation queries  
- Identifying patterns in default behavior  
- Generating summary metrics for dashboards  

---

### 5. Dashboard Development (Power BI)

Built a 3-page interactive dashboard:

#### Page 1: KPI Overview
- Total customers  
- Default rate  
- High-risk share  
- Delinquency trends  
- Risk distribution  

#### Page 2: Customer Behavior Analysis
- Credit score vs utilization patterns  
- Default trends based on missed payments  
- Age-based customer distribution  
- Income vs risk segmentation  

#### Page 3: Risk Drivers & Segmentation
- Decomposition tree for key drivers  
- Risk cluster identification  
- Income-based default analysis  
- Behavioral segmentation  

---

## Tech Stack

### Data Processing
- Python (Pandas, NumPy)

### Data Querying
- SQL (MySQL Workbench)

### Visualization
- Power BI (Dashboarding, Data Modeling, DAX)

---

## Key Highlights
- Identified behavioral drivers of default risk  
- Built segmentation-driven risk insights  
- Designed dashboards aligned with real-world risk analysis workflows  
- Created a structured approach from raw data to business insights  

---

## Project Structure

---

## Deliverables
- Cleaned dataset  
- SQL queries  
- Python scripts  
- Power BI dashboard  
- Business insights document (PDF + Markdown)  

---

## Learnings
- Importance of behavioral variables in risk analysis  
- End-to-end data pipeline development  
- Translating data into business insights  
- Dashboard design for decision-making  

---

## Contact
Shreya Jain  
Email: shreyajaiiin@gmail.com