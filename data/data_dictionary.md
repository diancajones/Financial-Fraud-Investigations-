# Dataset specification and reproducibility

Run `python src/generate_data.py` from the repository root. The generator writes `data/loan_applications.csv` and asserts unique IDs and exact category counts. Open the CSV in Excel or import into the MySQL 8 schema in `sql/schema.sql`.

| Outcome | Category | Count |
|---|---|---:|
| legitimate | none | 5500 |
| fraud | identity | 650 |
| fraud | income_employment | 600 |
| fraud | documents | 500 |
| fraud | duplicate | 400 |
| fraud | bank_ownership | 350 |
| pending | identity | 500 |
| pending | income_employment | 450 |
| pending | documents | 400 |
| pending | credit_discrepancy | 350 |
| pending | bank_ownership | 300 |

All 10,000 rows are fictional. Pending means unresolved, not confirmed fraud or legitimate. The 25% known-fraud share is an intentionally enriched simulation assumption, not a lender's actual rate. No actual names, SSNs, account numbers or consumer reports are used.

Fields: application_id (unique synthetic key), application_date (fictional 2026 date), loan_amount and annual_income (USD), monthly_debt (USD), credit_score (synthetic numeric value), six verification fields (clear, unresolved or discrepancy), reference_outcome and scenario_category (simulation labels for evaluation only). The labels must not be used as features for triage or risk scoring. Clear verification does not prove legitimacy; a discrepancy does not prove fraud. Credit score and debt are underwriting context, not fraud evidence.

Generator assertions are implemented; independent execution and MySQL import have not yet been verified.
