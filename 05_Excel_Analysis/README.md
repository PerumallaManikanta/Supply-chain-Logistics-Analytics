# 📊 05 · Excel Analysis | Summaries & Charts

**Supply Chain & Logistics Analytics · Stage 05 of 10**

[Project home](../README.md) · Previous: [Excel Power Query](../04_Excel_Power_Query/README.md) · Next: [MySQL Analysis](../06_MySQL_Analysis/README.md)

## 🎯 Objective

Explore the prepared supply-chain data in spreadsheet workbooks and present operational summaries.

## 📂 Workbooks

- [`Supply_Chain_Excel_Analysis_Workbook.xlsx`](Supply_Chain_Excel_Analysis_Workbook.xlsx) - multi-sheet analysis workbook.
- [`Supply_Chain_Logistics_Analytics.xlsx`](Supply_Chain_Logistics_Analytics.xlsx) - analysis workbook with a static `Pivot Analysis` summary sheet and a `Pivot Tables` sheet containing native PivotTables.

## ⚠️ Interpretation notes

**Workbook integrity warning:** inspection found thousands of `#REF!` formula references in the raw-data sheets, plus formula errors on the `Pivot Tables` sheet. Treat this workbook as needing repair; do not rely on its formula-driven dates, calculated values or PivotTable results until it is repaired and refreshed in Excel. The separate `Supply_Chain_Excel_Analysis_Workbook.xlsx` is not covered by this warning. Reconcile filters, date ranges, denominators and table grain before comparing workbook totals with SQL or Power BI results.

Use the [data dictionary](../10_Project_Documentation/DATA_DICTIONARY.md) and [KPI definitions](../10_Project_Documentation/KPI_DEFINITIONS.md) when reviewing workbook measures.

## ➡️ Next stage

Continue to [06 · MySQL Analysis](../06_MySQL_Analysis/README.md).
