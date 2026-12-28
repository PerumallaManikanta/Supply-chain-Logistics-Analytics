# 📥 01 · Raw Data | Source Data

**Supply Chain & Logistics Analytics · Stage 01 of 10**

[Project home](../README.md) · Next: [Data Profiling](../02_Data_Profiling/README.md)

## 🎯 Objective

Identify and document the original source-data handoff before profiling or transformation.

## 📂 Files

- [`supply chain all datasets.xlsx`](<supply chain all datasets.xlsx>) - source workbook added to this stage.

The eight prepared CSVs used by the downstream analysis are in [`03_Data_Cleaning/Cleaned_Datasets/`](../03_Data_Cleaning/Cleaned_Datasets/). Separate raw source CSV files are not included.

## 🔐 Data handling

Keep the source workbook unchanged. The cleaning script currently expects a differently named workbook in the cleaning-script folder; see 
[03 · Data Cleaning](../03_Data_Cleaning/README.md) before attempting to reproduce its run. Verify that any source data may be shared publicly and contains no credentials or private information.

## ➡️ Next stage

Review the available dataset inventory and structural checks in [02 · Data Profiling](../02_Data_Profiling/README.md).
