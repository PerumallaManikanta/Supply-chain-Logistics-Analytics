# Validation | Reproducibility & Quality Checks

This folder contains a reproducible CSV-level validation script and its generated evidence. The project review identified relationship-integrity risks; the script checks row counts, missing cells, exact duplicates and selected key relationships.

## Final checks to complete
1. Run `python validation/validate_project.py` from the repository root; inspect `validation/results/RESULTS.md`.
2. Execute every SQL query against the final MySQL schema and save actual result exports.
3. Reconcile SQL outputs with Excel / Power BI totals at matching data grain.
4. Confirm KPI definitions, filters, date logic and denominators.
5. Open both PBIX files in Power BI Desktop and verify refresh, relationships, measures and visuals.
6. Save a dated validation result and document any unresolved exceptions.
