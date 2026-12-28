# Supply Chain & Logistics Analytics — SQL Business Questions & Answers

**SQL dialect:** MySQL 8.0  
**Tables:** `orders`, `shipments`, `products`, `suppliers`, `warehouses`, `carriers`, `inventory`, `customer_complaints`

## Dataset scope

| Table | Rows | Columns |
|---|---:|---:|
| carriers | 30 | 6 |
| customer_complaints | 450 | 9 |
| inventory | 1,500 | 9 |
| orders | 5,885 | 11 |
| products | 300 | 8 |
| shipments | 6,000 | 13 |
| suppliers | 145 | 10 |
| warehouses | 20 | 6 |
| **Total** | **14,330** | **72** |

## Business questions and baseline answers

The companion `.sql` file contains 28 runnable MySQL questions. The following baseline answers are calculated directly from the uploaded CSVs; queries that depend on a particular aggregation/filter should be run in MySQL to reproduce the exact result.

| Question | Baseline answer from uploaded files |
|---|---|
| How many orders are recorded? | 5,885 |
| How many distinct customers appear in Orders? | 1,188 |
| How many shipment records are available? | 6,000 |
| How many distinct complaint records are available? | 450 |
| Which complaint category is most frequent? | Damaged goods (139), followed by Late delivery (132) |
| What is average complaint resolution time? | Approximately 8.25 days |
| What is total freight spend? | ₹68,648,968.33 |
| What is total shipment distance? | 7,352,684 km |
| What is weighted freight cost per kilometre? | Approximately ₹9.34/km |
| How many inventory records are below reorder point? | 126 |
| How many inventory records are at or below safety stock? | 496 |
| How many inventory records have zero or negative stock? | 1 |
| How many suppliers are marked Active? | 81 |
| What is average supplier rating? | Approximately 3.50 |
| What is average supplier lead time? | Approximately 15.86 days |

## Data-quality findings to disclose

These findings are important for a credible project. Do not hide them or silently delete the affected records.

1. **Orders → Products:** 120 distinct product IDs used by Orders have no match in Products. Queries should use `LEFT JOIN` when the goal is to retain all orders.
2. **Shipments → Orders:** 199 shipment rows refer to order IDs not found in Orders.
3. **Products → Suppliers:** 5 distinct supplier IDs referenced by Products have no match in Suppliers.
4. **Suppliers:** 6 missing cells exist in the supplied Suppliers CSV.
5. **Order status:** the Orders table includes `Unknown` (545 rows), as well as Cancelled and Returned statuses. State clearly which statuses are included in any sales KPI.
6. **Shipment date checks:** use SQL question Q24 to identify delivery dates earlier than shipment dates before interpreting delivery-duration metrics.
7. **Profit limitation:** product cost, labor, storage, refunds and other operating costs are not supplied. Therefore, do not call sales less freight “net profit”; at most, describe it as an estimated contribution after freight.
8. **Inventory timing:** inventory snapshots extend into 2026, while the order history ends in 2025. Do not assume the tables share the same observation window.

## Relationship map

- `orders.product_id` → `products.product_id`
- `orders.warehouse_id` → `warehouses.warehouse_id`
- `shipments.order_id` → `orders.order_id`
- `shipments.carrier_id` → `carriers.carrier_id`
- `customer_complaints.order_id` → `orders.order_id`
- `inventory.product_id` → `products.product_id`
- `inventory.warehouse_id` → `warehouses.warehouse_id`
- `products.supplier_id` → `suppliers.supplier_id`

**Join caution:** `shipments` can contain multiple rows per order, and `customer_complaints` should be treated as a separate fact table. Joining both to Orders at once can multiply rows and inflate totals. Aggregate each fact table to the required grain before combining measures.

## How to use

1. Create/import the eight CSVs as MySQL tables using the table names above.
2. Open `Supply_Chain_SQL_Business_Questions_Answers.sql` in MySQL Workbench.
3. Run each numbered query independently.
4. Compare the results with the baseline values above where applicable.
5. Export query result screenshots or CSVs for your GitHub documentation.
