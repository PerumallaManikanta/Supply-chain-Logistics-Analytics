# Capstone File Review | Supply Chain & Logistics Analytics

[Project home](../README.md) · [Documentation index](README.md)

## Included deliverables

| Area | Included files |
|---|---|
| Source data | `01_Raw_Data/supply chain all datasets.xlsx` |
| Prepared data | Eight CSVs in `03_Data_Cleaning/Cleaned_Datasets/` |
| Profiling | Dataset audit CSV in `02_Data_Profiling/` |
| Cleaning | `03_Data_Cleaning/dataset_cleaning.py` |
| Excel preparation | `04_Excel_Power_Query/Supply_Chain_Source_Workbook.xlsx` and Power Query cleaning/transformation guide (PDF and Markdown source) |
| Excel analysis | Two workbooks in `05_Excel_Analysis/` |
| MySQL analysis | Numbered SQL query file, Markdown companion and audit CSV in `06_MySQL_Analysis/` |
| Power BI | CSV-based and MySQL-based PBIX reports in `07_Power_BI_Dashboard/` |
| Python | Streamlit application and `requirements.txt` in `08_Python_Analysis/` |
| Final report | Capstone presentation in `09_Final_Report/` |
| Documentation and checks | Reference files in this folder and CSV validation files in `validation/` |

## Data availability

The public repository contains the source workbook and eight prepared CSVs (14,330 rows and 72 columns total). Separate raw source CSV files are not included. The `01_Raw_Data/` folder README describes the workbook.

The validation snapshot reports six missing cells in Suppliers, no exact duplicate rows, and unmatched keys between Orders and Products, Shipments and Orders, and Products and Suppliers. See [`../validation/results/RESULTS.md`](../validation/results/RESULTS.md) for counts.

## Verification boundaries

- The CSV validation script checks structure and selected key relationships; it does not verify business rules.
- The SQL question script is included, but a MySQL database dump and complete schema-creation script are not.
- The PBIX reports are included, but refresh, measures and visuals have not been independently validated here. No genuine Power BI screenshots are currently included.
- `Supply_Chain_Logistics_Analytics.xlsx` contains thousands of broken `#REF!` formula references in its raw-data tabs and formula errors on the PivotTables tab. Repair and refresh this workbook in Excel before relying on it. The other Excel workbook and presentation also need their figures reconciled with validated outputs.
- The cleaning script expects a differently named workbook beside the script and a differently named output folder. Update and verify those paths before rerunning with the workbook in `01_Raw_Data/`.
