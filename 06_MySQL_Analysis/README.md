# 🗄️ 06 · MySQL | Relational Analysis

**Supply Chain & Logistics Analytics · Stage 06 of 10**

[Project home](../README.md) · Previous: [Excel Analysis](../05_Excel_Analysis/README.md) · Next: [Power BI Dashboard](../07_Power_BI_Dashboard/README.md)

## 🎯 Objective

Use relational queries to investigate operational questions across orders, shipments, products, suppliers, warehouses, carriers, inventory and complaints.

## 📂 Files

- [`Supply_Chain_SQL_Business_Questions_Answers.sql`](Supply_Chain_SQL_Business_Questions_Answers.sql) - numbered MySQL analysis queries.
- [`Supply_Chain_SQL_Business_Questions_Answers.md`](Supply_Chain_SQL_Business_Questions_Answers.md) - question themes, baseline findings and interpretation cautions.
- [`Supply_Chain_Dataset_Audit.csv`](Supply_Chain_Dataset_Audit.csv) - audit reference.

## ▶️ Run and validate

The query file assumes that the CSVs have been imported as tables in a MySQL 8.0 schema. This repository does not include a database dump or a complete schema-creation script. Confirm table names and column names against your database before running the queries.

Aggregate shipment and complaint facts to the intended grain before joining them to orders. The currency of freight values is unspecified; do not attach a currency symbol.

## ➡️ Next stage

Continue to [07 · Power BI Dashboard](../07_Power_BI_Dashboard/README.md).
