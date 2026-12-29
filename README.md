# 📦 Supply Chain & Logistics Analytics

**End-to-end data analytics capstone | Excel · MySQL · Python · Power BI**

[Open the live Streamlit dashboard](https://supply-chain-logistics-analytics-jgqtnpv9rsvvka8x6wkilh.streamlit.app/)

## 🎯 Project objective

Explore supply-chain performance across orders, shipments, inventory, products, suppliers, carriers, warehouses and customer complaints. The project packages data preparation, spreadsheet analysis, SQL, BI reports, a Python dashboard and project documentation.

## 🧭 Project stages

| No. | Stage | Purpose |
|---:|---|---|
| 01 | [Raw Data](01_Raw_Data/README.md) | Source workbook |
| 02 | [Data Profiling](02_Data_Profiling/README.md) | Dataset inventory and quality review |
| 03 | [Data Cleaning](03_Data_Cleaning/README.md) | Cleaning script and prepared CSV datasets |
| 04 | [Excel Power Query](04_Excel_Power_Query/README.md) | Source workbook and cleaning/transformation guide |
| 05 | [Excel Analysis](05_Excel_Analysis/README.md) | Workbook-based summaries and charts |
| 06 | [MySQL Analysis](06_MySQL_Analysis/README.md) | Relational business questions and SQL |
| 07 | [Power BI Dashboard](07_Power_BI_Dashboard/README.md) | CSV-based and MySQL-based reports |
| 08 | [Python Analysis](08_Python_Analysis/README.md) | Streamlit operations dashboard |
| 09 | [Final Report](09_Final_Report/README.md) | Capstone presentation |
| 10 | [Project Documentation](10_Project_Documentation/README.md) | Data, KPI, query and file references |

Supporting material: [validation](validation/README.md) · [visual assets](assets/README.md)

## 📊 Prepared dataset

The eight included CSV files contain 14,330 rows and 72 columns in total.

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

The files are in [`03_Data_Cleaning/Cleaned_Datasets/`](03_Data_Cleaning/Cleaned_Datasets/). A source workbook, `supply chain all datasets.xlsx`, is in `01_Raw_Data/`; separate raw source CSV files are not included.

## ✅ Validation and interpretation

The structural validation snapshot reports six missing cells in Suppliers and no exact duplicate rows. It also reports 120 unmatched distinct `orders.product_id` values, 199 unmatched `shipments.order_id` values and 5 unmatched `products.supplier_id` values. All 450 distinct complaint order IDs match an order. See [validation results](validation/results/RESULTS.md).

- Shipments may have multiple records per order. Aggregate to the intended grain before joining.
- Treat customer complaints as a separate fact table to avoid multiplying order or shipment measures.
- Freight currency is unspecified. Do not add a currency symbol to freight values.
- Sales less freight is not net profit; relevant cost components are missing.
- The validation script checks CSV structure and selected relationships; it does not validate MySQL execution, Power BI measures or business rules.
- The `Supply_Chain_Logistics_Analytics.xlsx` workbook contains broken `#REF!` formulas; see the [Excel Analysis notes](05_Excel_Analysis/README.md) before using its calculations.

## 🚀 Run the dashboard locally

From the repository root:

```powershell
python -m pip install -r 08_Python_Analysis/requirements.txt
python -m streamlit run 08_Python_Analysis/streamlit_analytics_app.py
```

Keep the repository directory structure intact so the app can find the prepared CSVs.

## 🛠️ Tools

Microsoft Excel · MySQL 8.0 · Python · pandas · Streamlit · Microsoft Power BI Desktop

## 📌 Project status

Project files, a source workbook, two PBIX reports, Excel workbooks, SQL analysis, a Streamlit app, the presentation and CSV validation evidence are included. Review [Project Status](10_Project_Documentation/PROJECT_STATUS.md) for checks that still require execution or authentic Power BI evidence.
