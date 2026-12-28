# 🧹 03 · Data Cleaning | Prepared Datasets

**Supply Chain & Logistics Analytics · Stage 03 of 10**

[Project home](../README.md) · Previous: [Data Profiling](../02_Data_Profiling/README.md) · Next: [Excel Power Query](../04_Excel_Power_Query/README.md)

## 🎯 Objective

Keep the supplied cleaning routine and the prepared CSV files used by downstream project stages together.

## 📂 Files

- [`dataset_cleaning.py`](dataset_cleaning.py) - supplied pandas cleaning routine.
- [`Cleaned_Datasets/`](Cleaned_Datasets/) - eight prepared CSVs: orders, shipments, inventory, products, suppliers, carriers, warehouses and customer complaints.

## 📊 Dataset snapshot

The prepared files contain 14,330 rows and 72 columns in total. See the [dataset audit](../02_Data_Profiling/Supply_Chain_Dataset_Audit.csv) and [validation results](../validation/results/RESULTS.md) for counts and known integrity exceptions.

## 🔁 Reproducibility

The source workbook [`supply chain all datasets.xlsx`](<../01_Raw_Data/supply chain all datasets.xlsx>) is included, but separate raw CSVs are not. The supplied script currently expects `Supply chain & Logistics Analytics.xlsx` beside the script and uses a different output-directory name. Update those paths to match this repository and verify the workbook sheet names before rerunning it. The included CSVs are the current inputs for the analysis stages.

## ➡️ Next stage

Continue to [04 · Excel Power Query](../04_Excel_Power_Query/README.md).
