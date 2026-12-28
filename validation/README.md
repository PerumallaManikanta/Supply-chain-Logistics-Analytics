# ✅ Validation | Reproducibility & Quality Checks

[Project home](../README.md) · Related stage: [Data Profiling](../02_Data_Profiling/README.md)

## 🎯 Objective

Run structural checks on the prepared CSVs and retain a readable report of the results.

## 📂 Files

- [`validate_project.py`](validate_project.py) - CSV validation script.
- [`results/RESULTS.md`](results/RESULTS.md) - generated row, column, missing-value, duplicate and relationship summary.
- `results/dataset_quality_summary.csv` and `results/relationship_integrity_summary.csv` - machine-readable results.

## ▶️ Run

From the repository root:

```powershell
python validation/validate_project.py
```

The script checks the prepared CSVs. It does not execute the MySQL query bank, validate Power BI measures, prove business-rule correctness or reconcile the final presentation.

## 📊 Current snapshot

The checked-in results report 14,330 rows, 72 columns, six missing cells and zero exact duplicate rows. Relationship exceptions are documented in [`results/RESULTS.md`](results/RESULTS.md). Rerun the script after changing the CSVs and review the output before replacing the checked-in evidence.
