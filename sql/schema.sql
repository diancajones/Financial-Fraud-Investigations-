CREATE DATABASE IF NOT EXISTS loan_fraud_portfolio;
USE loan_fraud_portfolio;
CREATE TABLE IF NOT EXISTS loan_applications (
 application_id VARCHAR(16) PRIMARY KEY,
 application_date DATE NOT NULL,
 loan_amount DECIMAL(12,2) NOT NULL,
 annual_income DECIMAL(12,2) NOT NULL,
 monthly_debt DECIMAL(12,2) NOT NULL,
 credit_score SMALLINT NOT NULL,
 identity VARCHAR(20) NOT NULL,
 income_employment VARCHAR(20) NOT NULL,
 documents VARCHAR(20) NOT NULL,
 duplicate VARCHAR(20) NOT NULL,
 bank_ownership VARCHAR(20) NOT NULL,
 credit_discrepancy VARCHAR(20) NOT NULL,
 reference_outcome ENUM('legitimate','fraud','pending') NOT NULL,
 scenario_category VARCHAR(30) NOT NULL
);
-- Import data/loan_applications.csv with MySQL Workbench Table Data Import Wizard.
-- Reference outcome and scenario category are simulation labels, not investigator inputs.
SELECT reference_outcome, COUNT(*) AS applications
FROM loan_applications GROUP BY reference_outcome;
SELECT reference_outcome, scenario_category, COUNT(*) AS applications
FROM loan_applications GROUP BY reference_outcome, scenario_category;
