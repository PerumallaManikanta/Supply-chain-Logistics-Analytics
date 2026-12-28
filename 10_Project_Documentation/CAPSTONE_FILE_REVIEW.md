# Capstone intake review — Supply Chain & Logistics Analytics

## Files received
- 8 CSV datasets: carriers, customer_complaints, inventory, orders, products, shipments, suppliers, warehouses
- 2 Power BI files:
  - `Supply chain & Logistics Analytics(7).pbix`
  - `Supply chain & Logistics Analytics through MY SQL Database(10).pbix`
- 2 Python source files:
  - `Supply chain & Logistics Analytics.py` (dataset cleaning routine)
  - `Supply chain & Logistics Analytics through MYSQL to Python(3).py` (Streamlit analytics app)
- 1 compiled Python file (`dashboard.cpython-314.pyc`), which is not required if the source `.py` is retained.

## Power BI page inventory
Both PBIX files contain five report pages:
1. Supply Chain Performance
2. Carrier & Logistics Performance
3. Profitability Analysis
4. Inventory Intelligence
5. Supplier Intelligence

The first PBIX contains 18, 19, 15, 12 and 9 visuals across those pages respectively.
The MySQL-connected PBIX contains 19, 19, 14, 12 and 9 visuals respectively.

## Still needed for a fully reproducible portfolio package
1. **Excel workbook (`.xlsx`)** used for the original cleaning / analysis work, if you want the Excel stage documented and evidenced.
2. **Power BI page screenshots or a PDF export** from Power BI Desktop. The PBIX files contain report definitions and resources, but this environment cannot open Power BI Desktop to render an authentic screenshot of the live report. I have not substituted a fabricated screenshot.
3. **MySQL schema/export or `.sql` creation script**, if you have one. The uploaded Python app references eight MySQL tables but does not contain the full database DDL or an export of your database.
4. **Any Python notebook (`.ipynb`) or analysis outputs** if separate from the two uploaded `.py` scripts.

## Screenshot instructions
Open each PBIX in Power BI Desktop, select each of the five pages, and use **File → Export → Export to PDF** (or capture each page with Windows Snipping Tool). Upload the PDF or five page images here. That will let the documentation use genuine screenshots from your report.

## Important data interpretation notes
- Keep all source CSVs intact as the cleaned input layer.
- Use LEFT JOINs for relationships with unmatched keys so records are not silently dropped.
- Do not calculate true profit from sales minus freight alone; the available data does not include all cost components.
- Aggregate shipments and complaints separately before joining them to orders to avoid row multiplication.
