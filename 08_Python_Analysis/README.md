# 🐍 08 · Python | Streamlit Operations Dashboard

**Supply Chain & Logistics Analytics · Stage 08 of 10**

[Project home](../README.md) · Previous: [Power BI Dashboard](../07_Power_BI_Dashboard/README.md) · Next: [Final Report](../09_Final_Report/README.md)

## 🎯 Objective

Provide an interactive view of the prepared supply-chain datasets and their operational measures.

**Live dashboard:** [Open the public Streamlit app](https://supply-chain-logistics-analytics-jgqtnpv9rsvvka8x6wkilh.streamlit.app/)

## 📂 Files

- [`streamlit_analytics_app.py`](streamlit_analytics_app.py) - Streamlit application.
- [`requirements.txt`](requirements.txt) - Python dependencies used by the app.
- Data source: the eight prepared CSV files in [`../03_Data_Cleaning/Cleaned_Datasets/`](../03_Data_Cleaning/Cleaned_Datasets/).

## 🚀 Run locally

From the repository root:

```powershell
python -m pip install -r 08_Python_Analysis/requirements.txt
python -m streamlit run 08_Python_Analysis/streamlit_analytics_app.py
```

Keep the repository folder structure intact so the app can resolve the CSV directory.

## ⚠️ Data cautions

The validation snapshot reports unmatched keys and six missing cells in Suppliers. Shipment and complaint tables must be aggregated to the intended grain before joining. Freight currency is not specified, and contribution after freight is not accounting profit. See the [validation results](../validation/results/RESULTS.md).

## ➡️ Next stage

Continue to [09 · Final Report](../09_Final_Report/README.md).
