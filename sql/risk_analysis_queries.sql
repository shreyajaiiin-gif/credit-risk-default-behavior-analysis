-- =========================================
-- Consumer Cards Risk Analytics Project
-- Author: Shreya Jain
-- Purpose: Risk analysis using SQL
-- =========================================

-- 1. Portfolio Risk Overview
SELECT
    COUNT(*) AS total_customers,
    ROUND(AVG(default_flag) * 100, 2) AS default_rate_percent,
    ROUND(AVG(delinquency_flag) * 100, 2) AS delinquency_rate_percent,
    ROUND(AVG(utilization_ratio) * 100, 2) AS avg_utilization_percent,
    SUM(high_risk_customer_flag) AS high_risk_customers,
    ROUND(SUM(high_risk_customer_flag) * 100.0 / COUNT(*), 2) AS high_risk_customer_percent
FROM cleaned_citi_cards_risk_data;

-- 2. Risk Band Analysis
SELECT
    risk_band,
    COUNT(*) AS customer_count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM cleaned_citi_cards_risk_data), 2) AS customer_share_percent,
    ROUND(AVG(default_flag) * 100, 2) AS default_rate_percent,
    ROUND(AVG(delinquency_flag) * 100, 2) AS delinquency_rate_percent,
    ROUND(AVG(utilization_ratio) * 100, 2) AS avg_utilization_percent
FROM cleaned_citi_cards_risk_data
GROUP BY risk_band
ORDER BY default_rate_percent DESC;

-- 3. Risk by Income Band
SELECT
    income_band,
    COUNT(*) AS customers,
    ROUND(AVG(default_flag) * 100, 2) AS default_rate_percent,
    ROUND(AVG(delinquency_flag) * 100, 2) AS delinquency_rate_percent,
    ROUND(AVG(utilization_ratio) * 100, 2) AS avg_utilization_percent,
    ROUND(AVG(annual_income), 0) AS avg_income
FROM cleaned_citi_cards_risk_data
GROUP BY income_band
ORDER BY default_rate_percent DESC;

-- 4. Risk by Age Group
SELECT
    age_group,
    COUNT(*) AS customers,
    ROUND(AVG(default_flag) * 100, 2) AS default_rate_percent,
    ROUND(AVG(delinquency_flag) * 100, 2) AS delinquency_rate_percent,
    ROUND(AVG(utilization_ratio) * 100, 2) AS avg_utilization_percent
FROM cleaned_citi_cards_risk_data
GROUP BY age_group
ORDER BY default_rate_percent DESC;

-- 5. Risk by Credit Limit Band
SELECT
    credit_limit_band,
    COUNT(*) AS customers,
    ROUND(AVG(default_flag) * 100, 2) AS default_rate_percent,
    ROUND(AVG(delinquency_flag) * 100, 2) AS delinquency_rate_percent,
    ROUND(AVG(utilization_ratio) * 100, 2) AS avg_utilization_percent,
    ROUND(AVG(credit_limit), 0) AS avg_credit_limit
FROM cleaned_citi_cards_risk_data
GROUP BY credit_limit_band
ORDER BY default_rate_percent DESC;

-- 6. Monthly Risk Trend
SELECT
    statement_month,
    COUNT(*) AS total_customers,
    ROUND(AVG(default_flag) * 100, 2) AS default_rate_percent,
    ROUND(AVG(delinquency_flag) * 100, 2) AS delinquency_rate_percent,
    SUM(high_risk_customer_flag) AS high_risk_customers,
    ROUND(AVG(utilization_ratio) * 100, 2) AS avg_utilization_percent
FROM cleaned_citi_cards_risk_data
GROUP BY statement_month
ORDER BY statement_month;
 
-- 7. High-Risk Customer Drilldown
SELECT
    customer_id,
    statement_month,
    age,
    age_group,
    annual_income,
    income_band,
    credit_score,
    credit_limit,
    credit_limit_band,
    current_balance,
    ROUND(utilization_ratio * 100, 2) AS utilization_percent,
    days_past_due,
    missed_payments_6m,
    risk_band
FROM cleaned_citi_cards_risk_data
WHERE high_risk_customer_flag = 1
ORDER BY utilization_ratio DESC, days_past_due DESC, missed_payments_6m DESC
LIMIT 100;

-- 8. Data Quality Check
SELECT
    COUNT(*) AS total_rows,
    SUM(CASE WHEN annual_income IS NULL THEN 1 ELSE 0 END) AS missing_income,
    SUM(CASE WHEN credit_score IS NULL THEN 1 ELSE 0 END) AS missing_credit_score,
    SUM(CASE WHEN age < 18 OR age > 80 THEN 1 ELSE 0 END) AS invalid_age,
    SUM(CASE WHEN credit_limit <= 0 THEN 1 ELSE 0 END) AS invalid_credit_limit,
    SUM(CASE WHEN annual_income <= 0 THEN 1 ELSE 0 END) AS invalid_income,
    SUM(CASE WHEN utilization_ratio IS NULL THEN 1 ELSE 0 END) AS missing_utilization
FROM cleaned_citi_cards_risk_data;

-- 9. Payment Risk Analysis
SELECT
    missed_payments_6m,
    COUNT(*) AS customers,
    ROUND(AVG(default_flag) * 100, 2) AS default_rate_percent,
    ROUND(AVG(delinquency_flag) * 100, 2) AS delinquency_rate_percent,
    ROUND(AVG(utilization_ratio) * 100, 2) AS avg_utilization_percent
FROM cleaned_citi_cards_risk_data
GROUP BY missed_payments_6m
ORDER BY missed_payments_6m;

-- 10. Credit Score Risk Buckets
SELECT
    CASE
        WHEN credit_score < 580 THEN 'Poor'
        WHEN credit_score BETWEEN 580 AND 669 THEN 'Fair'
        WHEN credit_score BETWEEN 670 AND 739 THEN 'Good'
        WHEN credit_score BETWEEN 740 AND 799 THEN 'Very Good'
        ELSE 'Excellent'
    END AS credit_score_band,
    COUNT(*) AS customers,
    ROUND(AVG(default_flag) * 100, 2) AS default_rate_percent,
    ROUND(AVG(delinquency_flag) * 100, 2) AS delinquency_rate_percent,
    ROUND(AVG(utilization_ratio) * 100, 2) AS avg_utilization_percent
FROM cleaned_citi_cards_risk_data
GROUP BY credit_score_band
ORDER BY default_rate_percent DESC;



