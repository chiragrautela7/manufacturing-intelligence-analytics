# Manufacturing Intelligence & Production Performance Analytics

End-to-end portfolio project using Python, MySQL and Power BI concepts for a fictional automotive manufacturer. **All records are synthetic/generated for learning and demonstration; this is not real company data.**

## What's included
- `data/raw/automotive_manufacturing_raw.csv`: 50,020 rows (50,000 production records plus 20 intentional duplicates), 24 columns.
- `data/cleaned/production_cleaned.csv`: cleaned 50,000-row analytical dataset.
- `notebooks/01_Data_Cleaning_and_EDA.ipynb`: data quality, cleaning, KPIs, segmentation and charts.
- `sql/`: MySQL staging, dimensional model, fact table, business queries and window-function analysis. No views or stored procedures.
- `dashboard/index.html`: **interactive dashboard** that opens in a browser; filters for plant, shift and product.
- `power_bi/`: DAX measures and instructions to recreate a native Power BI report.

## Run the dashboard
Extract the ZIP and open `dashboard/index.html` in Chrome/Edge. No server or internet connection is required.

## Run Python
Install requirements with `pip install -r requirements.txt`, open the notebook in Jupyter, and run cells from top to bottom.

## MySQL
Create the database/staging table using `sql/01_create_database_and_staging.sql`, import the raw CSV with MySQL Workbench, then run scripts 02, 03 and 04 in order.

## Power BI
Import `data/cleaned/production_cleaned.csv` into Power BI Desktop and follow `power_bi/dashboard_build_guide.md`; measures are in `power_bi/dax_measures.dax`. The included HTML dashboard is a ready-to-open interactive dashboard preview, **not a .pbix file**.

## Key analysis themes
Production plan achievement, product quality, plant/line/shift performance, downtime, machine health, energy and production cost.

## Interactive dashboard preview
Open `dashboard/index.html` in Chrome or another modern browser. The standalone dashboard includes cross-filtering by plant, production line, shift and product, plus production trends, quality, downtime and product-level analysis. It is a browser-based portfolio preview; it is not a native Power BI `.pbix` file.
