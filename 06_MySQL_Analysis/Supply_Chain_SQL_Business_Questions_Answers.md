# Supply Chain & Logistics Analytics | SQL Business Questions

[Project home](../README.md) · [MySQL stage](README.md) · [Query index](../10_Project_Documentation/QUERY_INDEX.md)

**SQL dialect:** MySQL 8.0  
**Expected tables:** `orders`, `shipments`, `products`, `suppliers`, `warehouses`, `carriers`, `inventory`, `customer_complaints`

## Dataset scope

The CSV-derived baseline uses eight prepared datasets (14,330 rows and 72 columns total). A source workbook is in `01_Raw_Data/`; separate raw source CSVs and a complete MySQL schema export are not included.

## Business questions and CSV-derived baseline

The companion `.sql` file contains numbered MySQL questions. Values below are calculated from the included prepared CSVs; SQL results should be run against the intended schema before claiming the queries have been executed or verified.

| Question | Baseline from included CSVs |
|---|---|
| How many orders are recorded? | 5,885 |
| How many distinct customers appear in Orders? | 1,188 |
| How many shipment records are available? | 6,000 |
| How many complaint records are available? | 450 |
| Which complaint category is most frequent? | Damaged goods (139), followed by Late delivery (132) |
| What is average complaint resolution time? | Approximately 8.25 days |
| What is total freight? | 68,648,968.33 freight units; source currency is unspecified |
| What is total shipment distance? | 7,352,684 km |
| What is weighted freight per kilometre? | Approximately 9.34 freight units/km; currency is unspecified |
| How many inventory records are below reorder point? | 126 |
| How many inventory records are at or below safety stock? | 496 |
| How many inventory records have zero or negative stock? | 1 |
| How many suppliers are marked Active? | 81 |
| What is average supplier rating? | Approximately 3.50 |
| What is average supplier lead time? | Approximately 15.86 days |

## Data-quality findings

1. 120 distinct product IDs in Orders have no match in Products.
2. 199 shipment rows refer to order IDs not found in Orders.
3. 5 distinct supplier IDs referenced by Products have no match in Suppliers.
4. Suppliers contains six missing cells.
5. Orders includes `Unknown` status values as well as Cancelled and Returned statuses. State which statuses are included in each sales measure.
6. Review delivery-date ordering before interpreting duration metrics.
7. Product cost and several other cost components are unavailable. Sales less freight is not net profit.
8. Inventory snapshots extend into 2026 while order history ends in 2025; do not assume both tables describe the same time window.

## Relationship map

- `orders.product_id` → `products.product_id`
- `orders.warehouse_id` → `warehouses.warehouse_id`
- `shipments.order_id` → `orders.order_id`
- `shipments.carrier_id` → `carriers.carrier_id`
- `customer_complaints.order_id` → `orders.order_id`
- `inventory.product_id` → `products.product_id`
- `inventory.warehouse_id` → `warehouses.warehouse_id`
- `products.supplier_id` → `suppliers.supplier_id`

**Join caution:** Shipments can contain multiple rows per order, and complaints are a separate fact table. Aggregate each fact table to the required grain before combining measures to avoid row multiplication.

## How to use

1. Import the eight prepared CSVs into a MySQL 8.0 schema using the expected table names.
2. Review [`Supply_Chain_SQL_Business_Questions_Answers.sql`](Supply_Chain_SQL_Business_Questions_Answers.sql).
3. Validate table names, columns and query assumptions against the actual schema.
4. Run each numbered query independently and compare only like-for-like CSV baselines.
5. Record the database version, filters and any differences when publishing SQL results.
