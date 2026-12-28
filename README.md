# Supply Chain & Logistics Analytics Dashboard

A Streamlit dashboard for exploring supply-chain orders, shipments, inventory, suppliers, carriers, warehouses, products, and customer complaints.

## Run locally

From the project repository root:

```powershell
python -m pip install -r 08_Python_Analysis/requirements.txt
python -m streamlit run 08_Python_Analysis/streamlit_analytics_app.py
```

The app reads the eight cleaned CSV files from `03_Data_Cleaning/Cleaned_Datasets/`.

## Deploy

On Streamlit Community Cloud, select `08_Python_Analysis/streamlit_analytics_app.py` as the app entry point. Keep the `03_Data_Cleaning/Cleaned_Datasets/` folder and `08_Python_Analysis/requirements.txt` in the repository so the dashboard can load its data and dependencies.

The dashboard and cleaned CSVs in this repository are public.
