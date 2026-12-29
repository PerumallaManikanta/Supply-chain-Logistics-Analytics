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

- Separate raw source CSVs are not included. The cleaning script now reads and rewrites the eight prepared CSVs in place; the seven-sheet source workbook does not contain customer complaints and is not a source for all eight datasets.
- CSV validation reports 14,330 rows, 72 columns, six missing cells, no exact duplicate rows, and selected unmatched keys. It does not validate business rules.
- Both Excel analysis workbooks were reviewed and updated. The workbook with native PivotTables was repaired and refreshed in Excel; the inventory KPIs and status breakdown were completed in the companion workbook. No formula-reference or cached Excel errors remain in the repaired workbook.
- MySQL queries have not been verified against a live schema in this repository; no complete database dump or schema-creation script is included.
- Power BI refresh, measures and visuals still require review in Power BI Desktop. Genuine report screenshots are not included.
- Re-run or reconcile workbook and presentation figures against current validated outputs before making business claims.

## Recommended next checks

1. Import the prepared CSVs into MySQL, verify the schema and run the numbered SQL questions.
2. Open both PBIX files, configure data sources, and validate relationships, filters and measures.
3. Reconcile presentation metrics against results at matching data grain.
4. Add genuine report exports to `assets/` after review.
