# Investigation methodology

This independent simulation uses verification findings to prioritize review, not to adjudicate fraud. A discrepancy in identity, income/employment, documents, duplicate application screening or bank ownership receives priority investigation. Unresolved findings or credit report discrepancies receive further verification. Routine review is not automatic approval. Investigators must corroborate evidence before documenting any final disposition.

Existing monthly debt divided by gross monthly income is displayed separately for underwriting context. The illustrative 35% and 45% bands are project assumptions, not employer policy or lending eligibility thresholds. This ratio excludes proposed loan payments and is not a complete underwriting assessment. Credit score is never used as fraud evidence.

The six verification fields are simulated upstream results, not actual bureau queries or independent duplicate matching. Category workload totals may overlap. Requested loan principal is not realized loss or prevented fraud. Reference outcomes are used solely for retrospective comparison; pending outcomes are excluded from known-outcome evaluation. Referral rate is not fraud detection accuracy.

Run the generator, import its CSV using the schema, then execute sql/investigation_analysis.sql in MySQL 8. Export result grids to CSV for Excel reporting. No live MySQL execution or measured results have been verified yet.
