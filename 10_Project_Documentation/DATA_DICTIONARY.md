# Data Dictionary | Supply Chain & Logistics Analytics

The project contains eight subject areas. The supplied source files and cleaned CSVs are the authoritative place to confirm exact column names and data types.

| Dataset | Analytical role | Typical grain |
|---|---|---|
| Orders | Order demand, value and status | One row per order (confirm key uniqueness) |
| Shipments | Dispatch, delivery, distance and freight | One row per shipment record; multiple records may map to an order |
| Inventory | Stock, reorder and safety-stock position | Product / warehouse inventory record |
| Products | Product attributes and supplier mapping | One row per product |
| Suppliers | Supplier attributes and status | One row per supplier |
| Carriers | Carrier attributes | One row per carrier |
| Warehouses | Warehouse attributes and capacity | One row per warehouse |
| Customer complaints | Service issue and resolution details | One row per complaint |

**Relationship caution:** Validate primary and foreign keys against the actual CSV headers and database schema. The project review records unmatched IDs; do not assume referential integrity.
