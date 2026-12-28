# 🔎 02 · Data Profiling | Quality Assessment

**Supply Chain & Logistics Analytics · Stage 02 of 10**

[Project home](../README.md) · Previous: [Raw Data](../01_Raw_Data/README.md) · Next: [Data Cleaning](../03_Data_Cleaning/README.md)

## 🎯 Objective

Review the prepared datasets' size, missing values, duplicate rows and key relationships before interpreting results.

## 📂 Files

- [`Supply_Chain_Dataset_Audit.csv`](Supply_Chain_Dataset_Audit.csv) - dataset-level audit summary.
- [`validation/results/RESULTS.md`](../validation/results/RESULTS.md) - reproducible structural checks and relationship results.

## 📊 Quality snapshot

Across the eight prepared CSVs, the snapshot reports 14,330 rows, 72 columns, six missing cells (all in Suppliers) and no exact duplicate rows. It also identifies:

- 120 distinct order product IDs without a matching product.
- 199 shipment rows whose order IDs do not match an order.
- 5 distinct product supplier IDs without a matching supplier.

## ⚠️ Interpretation

Use left joins when unmatched records must remain visible. Review table grain before joining facts; shipment and complaint records can multiply order-level measures. These checks do not establish that business rules or downstream calculations are correct.

## ➡️ Next stage

Continue to [03 · Data Cleaning](../03_Data_Cleaning/README.md) for the supplied script and prepared CSVs.
