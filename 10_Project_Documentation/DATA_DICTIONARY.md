# Data Dictionary | Supply Chain & Logistics Analytics

[Project home](../README.md) · [Documentation index](README.md) · [Validation results](../validation/results/RESULTS.md)

The repository includes a source workbook in `01_Raw_Data/` and eight prepared CSV datasets in `03_Data_Cleaning/Cleaned_Datasets/`. Confirm exact headers and types in each prepared CSV before importing or writing queries; separate raw source CSVs are not included.

| Dataset | File | Rows | Columns | Typical grain |
|---|---|---:|---:|---|
| Orders | [`orders.csv`](../03_Data_Cleaning/Cleaned_Datasets/orders.csv) | 5,885 | 11 | One row per order; verify order ID uniqueness |
| Shipments | [`shipments.csv`](../03_Data_Cleaning/Cleaned_Datasets/shipments.csv) | 6,000 | 13 | One row per shipment record; multiple records may map to an order |
| Inventory | [`inventory.csv`](../03_Data_Cleaning/Cleaned_Datasets/inventory.csv) | 1,500 | 9 | Product / warehouse inventory record |
| Products | [`products.csv`](../03_Data_Cleaning/Cleaned_Datasets/products.csv) | 300 | 8 | One row per product |
| Suppliers | [`suppliers.csv`](../03_Data_Cleaning/Cleaned_Datasets/suppliers.csv) | 145 | 10 | One row per supplier |
| Carriers | [`carriers.csv`](../03_Data_Cleaning/Cleaned_Datasets/carriers.csv) | 30 | 6 | One row per carrier |
| Warehouses | [`warehouses.csv`](../03_Data_Cleaning/Cleaned_Datasets/warehouses.csv) | 20 | 6 | One row per warehouse |
| Customer complaints | [`customer_complaints.csv`](../03_Data_Cleaning/Cleaned_Datasets/customer_complaints.csv) | 450 | 9 | One row per complaint |

## Relationship map

- `orders.product_id` → `products.product_id`
- `orders.warehouse_id` → `warehouses.warehouse_id`
- `shipments.order_id` → `orders.order_id`
- `shipments.carrier_id` → `carriers.carrier_id`
- `customer_complaints.order_id` → `orders.order_id`
- `inventory.product_id` → `products.product_id`
- `inventory.warehouse_id` → `warehouses.warehouse_id`
- `products.supplier_id` → `suppliers.supplier_id`

## Data-quality notes

The checked-in validation results report 120 unmatched distinct order product IDs, 199 unmatched shipment order IDs, 5 unmatched product supplier IDs and six missing cells in Suppliers. Do not assume referential integrity; retain and investigate unmatched records when appropriate.

Shipments and complaints are separate fact tables. Aggregate each to the intended grain before combining measures with orders.
