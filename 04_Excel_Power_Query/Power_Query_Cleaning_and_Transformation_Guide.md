# Power Query Data Cleaning & Transformation Guide

**Supply Chain & Logistics Analytics · Stage 04 of 10**

[Project home](../README.md) · [Excel Power Query README](README.md) · [Validation results](../validation/results/RESULTS.md)

## Purpose

Summarize the available workbook evidence, the cleaning controls documented in the supplied Python routine, and a safe Power Query workflow for preparing the supply-chain tables.

## Workbook evidence

`Supply_Chain_Source_Workbook.xlsx` contains eight named query connections: `orders`, `shipments`, `inventory`, `products`, `suppliers`, `carriers`, `warehouses` and `customer_complaints`.

The Stage 01 source workbook, `supply chain all datasets.xlsx`, has seven named data sheets and does not include a `customer_complaints` sheet. Reconcile this source/workbook difference before treating that workbook as the source for all eight prepared CSVs.

The workbook contains query connections and loaded tables. The transformation logic and refresh behavior have not been independently audited; the steps below distinguish supplied Python behavior from a recommended Power Query workflow.

## Cleaning controls in the supplied Python routine

The following behaviors are visible in `03_Data_Cleaning/dataset_cleaning.py`. They are Python cleaning steps, not verified Power Query steps:

- Remove a byte-order mark and surrounding whitespace from column names; normalize names to lowercase underscore style.
- Drop empty or `Unnamed` columns and fully blank rows.
- Trim text values and convert blank strings plus `NA`, `N/A` and `NULL` markers to missing values.
- Parse columns whose names contain `date`; count invalid date values.
- Coerce configured numeric fields to numbers and treat negative values as missing for fields expected to be non-negative. Ratings are excluded from that non-negative rule.
- Count and remove exact duplicate rows.
- Save prepared CSVs with UTF-8 BOM encoding and write a cleaning audit.

## Recommended Power Query workflow

1. Connect to the intended workbook and select the correct sheets or tables. Keep the source layer unchanged.
2. Promote headers only when the selected source has a header row; remove blank and unnamed columns.
3. Standardize column names and trim text values. Replace only documented null markers.
4. Assign types by meaning: dates as dates, IDs as text where leading zeros matter, and measures as numeric values.
5. Profile conversion errors and negative values. Correct or flag them rather than silently discarding records.
6. Remove duplicate rows only after deciding whether exact-row or key-based duplicates are the relevant rule.
7. Load each subject area to a separate table and compare output row counts with the expected dataset snapshot.
8. Record the query name, applied steps, source, refresh date and any exceptions.

## Validation snapshot

The checked-in prepared-CSV validation reports 14,330 rows across eight datasets, six missing cells in Suppliers, and no exact duplicate rows. It also reports 120 unmatched `orders.product_id` values, 199 unmatched `shipments.order_id` values and 5 unmatched `products.supplier_id` values. These are CSV validation results, not proof that the workbook's Power Query transformations produced the same results.

## Analysis safeguards

- Shipments may contain multiple records per order. Aggregate to the intended grain before joining to order-level measures.
- Treat complaints as a separate fact table to avoid multiplying order or shipment totals.
- Preserve unmatched keys for investigation; do not silently drop them with inner joins.
- Freight currency is unspecified. Sales less freight is not net profit.

## Reproducibility notes

The supplied cleaning routine currently expects `Supply chain & Logistics Analytics.xlsx` beside the script and uses a different output-directory name. The Stage 01 workbook has a different filename and location. Update and verify those paths and the source sheet names before attempting a reproducible refresh.

See [`03_Data_Cleaning/README.md`](../03_Data_Cleaning/README.md), [`03_Data_Cleaning/dataset_cleaning.py`](../03_Data_Cleaning/dataset_cleaning.py) and [`validation/results/RESULTS.md`](../validation/results/RESULTS.md) for related implementation and evidence.
