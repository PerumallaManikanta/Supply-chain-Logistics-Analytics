# Project Status | Supply Chain & Logistics Analytics

[Project home](../README.md) · [Documentation index](README.md) · [Validation results](../validation/results/RESULTS.md)

## Included

- Source workbook in `01_Raw_Data/`, eight prepared CSV datasets and a dataset audit.
- Cleaning script and CSV structural validation script with checked-in results.
- Excel source workbook, Power Query transformation guide and two Excel analysis workbooks.
- MySQL question script and Markdown companion.
- Two Power BI PBIX reports.
- Streamlit app, Python requirements and public live dashboard.
- Capstone presentation and stage-based documentation.

## Known boundaries

- Separate raw source CSVs are not included. The source workbook is present, but its filename and location do not match the workbook path currently expected by the cleaning script.
- CSV validation reports 14,330 rows, 72 columns, six missing cells, no exact duplicate rows, and selected unmatched keys. It does not validate business rules.
- MySQL queries have not been verified against a live schema in this repository; no complete database dump or schema-creation script is included.
- Power BI refresh, measures and visuals still require review in Power BI Desktop. Genuine report screenshots are not included.
- Re-run or reconcile workbook and presentation figures against current validated outputs before making business claims.

## Recommended next checks

1. Update and verify the cleaning-script source/output paths if the Stage 01 workbook is intended as its input.
2. Import the prepared CSVs into MySQL, verify schema and run the numbered SQL questions.
3. Open both PBIX files, configure data sources, and validate relationships, filters and measures.
4. Reconcile Excel and presentation metrics against results at matching data grain.
5. Add genuine report exports to `assets/` after review.
