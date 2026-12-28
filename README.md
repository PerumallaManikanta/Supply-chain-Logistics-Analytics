# Supply Chain & Logistics Analytics

## Operations dashboard

An interactive Streamlit dashboard for reviewing the supplied supply-chain data across orders, shipments, inventory, products, suppliers, carriers, warehouses, and customer complaints.

**Live dashboard:** [Open the public app](https://supply-chain-logistics-analytics-jgqtnpv9rsvvka8x6wkilh.streamlit.app/)

## Included datasets

The dashboard uses the eight cleaned CSV files in `03_Data_Cleaning/Cleaned_Datasets/`.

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

## Data quality and interpretation

The validation snapshot for these files reports six missing cells, all in the suppliers dataset, and no exact duplicate rows. It also identifies unmatched keys across several relationships:

- 120 distinct `orders.product_id` values do not match a product record.
- 199 distinct `shipments.order_id` values do not match an order record.
- 5 distinct `products.supplier_id` values do not match a supplier record.

Interpret joined results carefully. An order may have multiple shipment rows, so aggregate shipments to the intended grain before joining to orders. The dashboard omits sales for selected orders without a matching product price while still counting available shipment freight. Freight currency is not specified in the supplied data; freight totals should not be assigned a currency symbol. Contribution after freight is an estimate, not accounting profit.

The order and shipment files end on December 10, 2025. The included data also has 941 orders in January 2025 versus 240 in January 2024; validate this 3.9x difference before using annual totals for decisions.

## Run locally

From the repository root, install the listed dependencies and start the app:

```powershell
python -m pip install -r 08_Python_Analysis/requirements.txt
python -m streamlit run 08_Python_Analysis/streamlit_analytics_app.py
```

The app's default data source is the included CSV files.

## Repository structure

```text
03_Data_Cleaning/Cleaned_Datasets/   Eight cleaned CSV datasets
08_Python_Analysis/                  Streamlit app, requirements, and app README
README.md                            Project and data overview
```

## Public data

This public repository includes the dashboard source and all eight cleaned CSV files. Anyone can view and download its contents.
