# Power BI report build

A working standalone dashboard is supplied at `dashboard/index.html`. To build the native Power BI report, import `data/cleaned/production_cleaned.csv` (or the SQL fact/dimension tables), set `production_date` to Date, and create a star-schema model.

## Report pages
1. Executive Overview: cards for Actual Units, Plan Achievement %, Defect Rate %, Downtime, Production Cost; monthly production line chart; plant output bar chart.
2. Quality: defect rate by product, plant and shift; defect units trend; temperature/vibration exception table.
3. Operations: downtime by reason, machine downtime ranking, output by line and shift.
4. Cost & Energy: production cost by plant/product, energy consumption trend, scrap cost.

Add slicers for date, plant, production line, product and shift. Measures are in `dax_measures.dax`.
