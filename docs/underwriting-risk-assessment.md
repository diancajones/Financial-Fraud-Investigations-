# Underwriting and fraud risk assessment

Independent fictional portfolio assessment by Dianca Jones. This matrix applies to the five standalone casebook examples, not the full synthetic dataset. Severity is an illustrative review priority, not a probability of fraud or a lending decision.

| Case | Risk | Requested principal | Severity | Evidence status | Recommended action |
|---|---|---:|---|---|---|
| FI-001 | Identity theft | $18,500 | High | Confirmed in scenario | Escalate; recommend stop processing |
| FI-002 | Income inconsistency | $24,000 | Moderate | Unresolved | Defer recommendation pending verification |
| FI-003 | Document alteration | $32,000 | High | Confirmed in scenario | Escalate; recommend stop processing |
| FI-004 | Duplicate submission | $12,000 | Low | Explained | Return to routine underwriting |
| FI-005 | Account ownership mismatch | $27,500 | High | Unresolved | Defer disbursement recommendation |

## Severity framework
High: corroborated serious fraud or unresolved material identity/account ownership risk requiring escalation or a disbursement hold recommendation. Moderate: material inconsistency requiring additional evidence. Low: corroborated explanation resolves the referral. Severity is assigned using case evidence and potential impact, not credit score or protected characteristics. High severity does not establish fraud.

## Underwriting review
Evaluate verified income, existing monthly debt, requested principal and credit report discrepancies separately from fraud evidence. The dataset's existing debt-to-income ratio excludes the proposed loan payment; a complete affordability assessment would require loan terms, payment amount and verified obligations. No automatic approval or denial is implemented. Route final decisions to authorized underwriting personnel, with appropriate documented reasons and applicable compliance review.

## Proposed controls and testing
| Control | Suggested owner | Proposed effectiveness test |
|---|---|---|
| Independent identity check and evidence review | Fraud operations | Sample applicable cases for documented independent identity corroboration and authorized disposition |
| Reconcile income periods and confirm employment | Underwriting | Sample applicable cases for documented current payroll and employer confirmation and authorized disposition |
| Source verification and evidence provenance | Fraud operations | Sample applicable cases for documented independent source document confirmation and authorized disposition |
| Duplicate warning and linked audit trail | Loan operations | Sample applicable cases for documented linked case records and applicant confirmation and authorized disposition |
| Verify ownership before release | Loan operations | Sample applicable cases for documented independent ownership confirmation and authorized disposition |
| Case audit trail and escalation | Fraud operations | Sample cases for evidence source, rationale, reviewer and closure status |
| Separation of fraud and credit review | Underwriting | Review decisions for documented independent credit and fraud rationale |

Controls are recommendations, not implemented or tested controls. Suggested owners are fictional functional roles.

## Executive risk summary
High review severity: 3 cases, $78,000 requested principal; moderate: 1 case, $24,000; low: 1 case, $12,000. Total $114,000. Of this amount, $50,500 is associated with confirmed fictional fraud, $51,500 with unresolved cases and $12,000 with an explained duplicate. None represents actual loss or prevented loss.

Prioritize independent source verification, consistent case documentation, authorized disposition and follow-up on unresolved evidence. Monitor referral volume, aging, evidence completion and quality review outcomes; do not interpret referral rate as fraud accuracy.
