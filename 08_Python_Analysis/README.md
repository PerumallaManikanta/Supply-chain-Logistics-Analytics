# Streamlit Analytics App

This folder contains the Python dashboard used to explore the supply-chain datasets in this repository.

**Live app:** [Open the public dashboard](https://supply-chain-logistics-analytics-jgqtnpv9rsvvka8x6wkilh.streamlit.app/)

## Files

| File | Purpose |
|---|---|
| `streamlit_analytics_app.py` | Streamlit dashboard application. |
| `requirements.txt` | Python packages used by the app. |

## Data source

The deployed dashboard uses the eight CSV files in `../03_Data_Cleaning/Cleaned_Datasets/`, relative to this folder. The included datasets contain 14,330 rows and 72 columns in total.

| CSV file | Rows | Columns |
|---|---:|---:|
| `orders.csv` | 5,885 | 11 |
| `shipments.csv` | 6,000 | 13 |
| `inventory.csv` | 1,500 | 9 |
| `products.csv` | 300 | 8 |
| `suppliers.csv` | 145 | 10 |
| `carriers.csv` | 30 | 6 |
| `warehouses.csv` | 20 | 6 |
| `customer_complaints.csv` | 450 | 9 |

## Data notes

- The validation snapshot reports six missing cells in `suppliers.csv` and no exact duplicate rows across the eight CSVs.
- It reports unmatched distinct keys for `orders.product_id` (120), `shipments.order_id` (199), and `products.supplier_id` (5). Consider these gaps when interpreting joined measures.
- Orders and shipments both end on December 10, 2025. January 2025 contains 941 orders versus 240 in January 2024; validate this difference before drawing annual comparisons.
- An order may have multiple shipment rows. Aggregate at the intended grain before joining orders and shipments.
- Freight currency is not specified. Contribution after freight is an estimate, not accounting profit.

## Run locally

From the repository root, install the packages and start the dashboard:

```powershell
python -m pip install -r 08_Python_Analysis/requirements.txt
python -m streamlit run 08_Python_Analysis/streamlit_analytics_app.py
```

The app defaults to the included CSV data. Keep the repository folder structure intact so the relative dataset path resolves.
