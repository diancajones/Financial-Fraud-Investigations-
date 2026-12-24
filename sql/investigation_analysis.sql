USE loan_fraud_portfolio;

-- Portfolio-only triage rules; not LendingPoint policy.
-- Reference outcomes are deliberately excluded from investigator inputs.
CREATE OR REPLACE VIEW investigation_queue AS
WITH evidence AS (
 SELECT application_id, application_date, loan_amount, credit_score,
 ROUND(100 * monthly_debt / NULLIF(annual_income / 12, 0), 2) AS existing_debt_to_income_pct,
 identity, income_employment, documents, duplicate, bank_ownership, credit_discrepancy,
 (identity = 'discrepancy') + (income_employment = 'discrepancy') +
 (documents = 'discrepancy') + (duplicate = 'discrepancy') +
 (bank_ownership = 'discrepancy') AS discrepancy_count,
 (identity = 'unresolved') + (income_employment = 'unresolved') +
 (documents = 'unresolved') + (duplicate = 'unresolved') +
 (bank_ownership = 'unresolved') AS unresolved_count
 FROM loan_applications
)
SELECT evidence.*,
 CASE WHEN discrepancy_count > 0 THEN 'Priority investigation'
      WHEN unresolved_count > 0 OR credit_discrepancy <> 'clear' THEN 'Further verification'
      ELSE 'Routine review' END AS review_priority,
 CASE WHEN existing_debt_to_income_pct >= 45 THEN 'Elevated debt burden'
      WHEN existing_debt_to_income_pct >= 35 THEN 'Moderate debt burden'
      ELSE 'Lower debt burden' END AS underwriting_context
FROM evidence;

-- 1. Investigator work queue
SELECT * FROM investigation_queue
WHERE review_priority <> 'Routine review'
ORDER BY discrepancy_count DESC, unresolved_count DESC, application_date, application_id;

-- 2. Evidence-specific workload; categories may overlap
SELECT 'Identity' AS evidence_type, COUNT(*) AS flagged FROM investigation_queue WHERE identity <> 'clear'
UNION ALL SELECT 'Income/employment', COUNT(*) FROM investigation_queue WHERE income_employment <> 'clear'
UNION ALL SELECT 'Documents', COUNT(*) FROM investigation_queue WHERE documents <> 'clear'
UNION ALL SELECT 'Duplicate application', COUNT(*) FROM investigation_queue WHERE duplicate <> 'clear'
UNION ALL SELECT 'Bank ownership', COUNT(*) FROM investigation_queue WHERE bank_ownership <> 'clear'
UNION ALL SELECT 'Credit discrepancy', COUNT(*) FROM investigation_queue WHERE credit_discrepancy <> 'clear';

-- 3. Requested principal under review; not realized or prevented loss
SELECT review_priority, COUNT(*) AS applications, SUM(loan_amount) AS requested_principal
FROM investigation_queue GROUP BY review_priority;

-- 4. Separate underwriting context from investigation priority
SELECT underwriting_context, review_priority, COUNT(*) AS applications
FROM investigation_queue GROUP BY underwriting_context, review_priority;

-- 5. Monthly workload
SELECT DATE_FORMAT(application_date,'%Y-%m') AS application_month, review_priority,
 COUNT(*) AS applications, SUM(loan_amount) AS requested_principal
FROM investigation_queue GROUP BY application_month, review_priority
ORDER BY application_month, review_priority;

-- 6. Retrospective simulation validation only; never use labels for triage
SELECT a.reference_outcome, q.review_priority, COUNT(*) AS applications
FROM loan_applications a JOIN investigation_queue q USING (application_id)
GROUP BY a.reference_outcome, q.review_priority;

-- 7. Known-outcome evaluation: pending cases excluded, review is not a fraud finding
SELECT
 SUM(a.reference_outcome='fraud' AND q.review_priority<>'Routine review') AS known_fraud_referred,
 SUM(a.reference_outcome='fraud') AS known_fraud_total,
 SUM(a.reference_outcome='legitimate' AND q.review_priority<>'Routine review') AS legitimate_referred,
 SUM(a.reference_outcome='legitimate') AS legitimate_total
FROM loan_applications a JOIN investigation_queue q USING (application_id)
WHERE a.reference_outcome IN ('fraud','legitimate');
