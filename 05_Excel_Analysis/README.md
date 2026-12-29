# 📊 05 · Excel Analysis | Summaries & Charts

**Supply Chain & Logistics Analytics · Stage 05 of 10**

[Project home](../README.md) · Previous: [Excel Power Query](../04_Excel_Power_Query/README.md) · Next: [MySQL Analysis](../06_MySQL_Analysis/README.md)

## 🎯 Objective

Explore the prepared supply-chain data in spreadsheet workbooks and present operational summaries.

## 📂 Workbooks

- [`Supply_Chain_Excel_Analysis_Workbook.xlsx`](Supply_Chain_Excel_Analysis_Workbook.xlsx) - multi-sheet analysis workbook.
- [`Supply_Chain_Logistics_Analytics.xlsx`](Supply_Chain_Logistics_Analytics.xlsx) - analysis workbook with a static `Pivot Analysis` summary sheet and a `Pivot Tables` sheet containing native PivotTables.

## ✅ Workbook verification

The broken formula references in `Supply_Chain_Logistics_Analytics.xlsx` were replaced with corresponding values from the prepared CSVs, and all 11 native PivotTables were refreshed in Excel. The carrier-performance PivotTable was moved to avoid overlap with another table. The saved workbook has no `#REF!` formulas or cached Excel error values.

The separate `Supply_Chain_Excel_Analysis_Workbook.xlsx` now includes the missing inventory KPI counts (126 below reorder point; 496 at or below safety stock) and a completed, mutually exclusive inventory-status breakdown (496 at/below safety stock, 7 below reorder point, 997 healthy). The KPI thresholds are independent and may overlap; the status breakdown checks safety stock first.

Reconcile filters, date ranges, denominators and table grain before comparing workbook totals with SQL or Power BI results.

Use the [data dictionary](../10_Project_Documentation/DATA_DICTIONARY.md) and [KPI definitions](../10_Project_Documentation/KPI_DEFINITIONS.md) when reviewing workbook measures.

## ➡️ Next stage

Continue to [06 · MySQL Analysis](../06_MySQL_Analysis/README.md).
