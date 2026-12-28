# Supply Chain & Logistics Analytics Portfolio

**End-to-end Data Analytics Capstone | Excel · MySQL · Python · Power BI**

This repository organizes the Supply Chain & Logistics Analytics capstone into a reproducible, stage-based portfolio. It contains prepared datasets, SQL analysis, Excel workbooks, Power BI reports, Python analysis assets, validation notes and the final presentation. Raw source files are not included.

**Live dashboard:** [Open the public Streamlit app](https://supply-chain-logistics-analytics-jgqtnpv9rsvvka8x6wkilh.streamlit.app/)

## Project objective

Investigate supply-chain and logistics performance across orders, shipments, carriers, inventory, suppliers, warehouses and customer complaints. The analysis is designed to help operations teams understand delivery performance, freight cost, inventory risk and service issues.

## Repository roadmap

| Stage | Folder | Purpose | Main deliverables |
|---|---|---|---|
| 01 | `01_Raw_Data/` | Source-data staging | Raw source files are not included |
| 02 | `02_Data_Profiling/` | Initial quality review | Dataset audit |
| 03 | `03_Data_Cleaning/` | Data preparation | Cleaning script and eight prepared CSVs |
| 04 | `04_Excel_Power_Query/` | Workbook input / preparation | Source Excel workbook |
| 05 | `05_Excel_Analysis/` | Spreadsheet analysis | Pivot Analysis and Excel analysis workbooks |
| 06 | `06_MySQL_Analysis/` | Relational analysis | MySQL business questions and SQL scripts |
| 07 | `07_Power_BI_Dashboard/` | Interactive reporting | Two Power BI PBIX reports |
| 08 | `08_Python_Analysis/` | Python analysis | Streamlit analytics app |
| 09 | `09_Final_Report/` | Business communication | Capstone presentation |
| 10 | `10_Project_Documentation/` | Reference hub | File review and documentation |
| — | `validation/` | Reproducibility checks | CSV validation script and generated results |
| — | `assets/` | Visual evidence | Genuine report screenshots / diagrams (add after export) |

## Dataset overview

The prepared project dataset contains eight subject areas:

| Dataset | Rows | Columns |
|---|---:|---:|
| Orders | 5,885 | 11 |
| Shipments | 6,000 | 13 |
| Inventory | 1,500 | 9 |
| Products | 300 | 8 |
| Suppliers | 145 | 10 |
| Carriers | 30 | 6 |
| Warehouses | 20 | 6 |
| Customer complaints | 450 | 9 |
| **Total** | **14,330** | **72** |

Refer to `02_Data_Profiling/Supply_Chain_Dataset_Audit.csv` and `validation/results/RESULTS.md` for the validation snapshot and known integrity limitations.

## Important analytical cautions

- Shipment data can contain multiple rows per order. Aggregate at the appropriate grain before joining to orders to avoid inflated totals.
- Customer complaints are a separate fact table; avoid multiplying order or shipment measures when joining.
- The validation snapshot reports six missing cells in suppliers and no exact duplicate rows. It identifies 120 distinct unmatched `orders.product_id` values, 199 unmatched `shipments.order_id` values and 5 unmatched `products.supplier_id` values.
- Freight currency is not specified in the supplied data. Do not label freight totals with a currency symbol until confirmed.
- The available data does not support a fully defensible net-profit calculation because some cost components are absent.
- The Excel Pivot Analysis workbook contains calculated, formatted pivot-style summaries and charts; these are not native Excel PivotTable objects.
- Power BI screenshots are intentionally not fabricated. Export genuine report pages from Power BI Desktop and place them in `assets/`.

## Tools

- Microsoft Excel
- MySQL 8.0 (SQL analysis)
- Python (pandas, matplotlib, seaborn, Streamlit)
- Microsoft Power BI Desktop

## How to explore

1. Review `02_Data_Profiling/` and the validation results. Raw source files are not included.
2. Review the prepared datasets and cleaning script in `03_Data_Cleaning/`.
3. Open the Excel workbooks in `05_Excel_Analysis/`.
4. Review the SQL questions and queries in `06_MySQL_Analysis/`.
5. Open the PBIX files in Power BI Desktop.
6. Review the Python app and final presentation.

## Status

The repository structure and existing project deliverables have been organized. A structural CSV validation script has been run and its results are saved in `validation/results/RESULTS.md`. SQL execution against the final MySQL schema, genuine Power BI screenshot export, and final report evidence remain to be verified. Do not interpret folder creation as proof that every analytical result has been independently re-executed.

## Author

P. Manikanta | Data Analyst Portfolio Project
