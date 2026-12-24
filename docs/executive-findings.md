# Executive findings and recommendations
**Dianca Jones | Independent loan fraud investigation simulation**

## Executive summary
The project demonstrates evidence-based loan fraud investigation, separate underwriting risk review, and executive reporting. The approved synthetic dataset design contains 10,000 applications: 5,500 legitimate reference outcomes, 2,500 simulated fraud outcomes and 2,000 unresolved outcomes. These are design counts, not measured detection results or LendingPoint statistics.

## Illustrative case findings
| Disposition | Cases | Requested principal |
|---|---:|---:|
| Confirmed fictional fraud | 2 | $50,500 |
| Pending verification | 2 | $51,500 |
| Explained duplicate | 1 | $12,000 |
| Total | 5 | $114,000 |

The five standalone case studies demonstrate why identity discrepancies, inconsistent income, altered documents, duplicate submissions and ownership mismatches require distinct evidence and review. Three cases carry high review severity ($78,000 requested principal). Severity is not a fraud probability. Requested principal is not actual loss, avoided loss or funded volume.

## Recommended actions
| Priority | Recommendation | Proposed owner | Proposed measure |
|---|---|---|---|
| High | Independently corroborate identity, document authenticity and disbursement account ownership before authorized disposition | Fraud / Loan Operations | Evidence completion and quality review |
| High | Resolve pending cases through documented follow-up | Fraud / Underwriting | Open-case aging and unresolved evidence |
| Medium | Reconcile income periods and verify employment | Underwriting | Verification completeness |
| Medium | Link duplicate submissions and retain an audit trail | Loan Operations | Duplicate resolution quality |
| Medium | Separate creditworthiness from fraud findings and require authorized review | Underwriting | Documented decision rationale |

## Limitations and next steps
The casebook is fictional and independent of the dataset generator. No real customer records or proprietary systems were accessed. The generator and MySQL queries are published, but actual generation, import and live SQL execution remain unverified; no detection accuracy or realized savings is claimed. Proposed controls have not been implemented or tested. Next steps: run the generator, reconcile counts, execute SQL in MySQL 8, validate results and document any discrepancies.

[Interactive dashboard](https://diancajones.github.io/Financial-Fraud-Investigations-/)
