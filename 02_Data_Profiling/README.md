# 02 · Data Profiling | Quality Assessment

**Objective:** Understand dataset size, structure and known integrity risks before analysis.

## Evidence
- `Supply_Chain_Dataset_Audit.csv` — dataset-level audit summary.

## Known issues from the project review
- 120 distinct product IDs in Orders do not match Products.
- 199 shipment rows reference order IDs not found in Orders.
- Five supplier IDs in Products do not match Suppliers.
- Six missing cells were identified in Suppliers.
- No exact duplicate rows were identified in the eight prepared datasets.

Investigate these exceptions before relying on cross-table results.
