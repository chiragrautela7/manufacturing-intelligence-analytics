USE manufacturing_intelligence;
-- Executive KPIs
SELECT SUM(planned_units) planned, SUM(actual_units) actual, SUM(good_units) good_units, SUM(defective_units) defects, ROUND(100*SUM(actual_units)/NULLIF(SUM(planned_units),0),2) plan_achievement_pct, ROUND(100*SUM(defective_units)/NULLIF(SUM(actual_units),0),2) defect_rate_pct, SUM(downtime_minutes) downtime_min, SUM(total_production_cost) production_cost FROM fact_production;
-- Plant performance
SELECT p.plant_id, SUM(f.actual_units) actual_units, SUM(f.defective_units) defects, SUM(f.downtime_minutes) downtime FROM fact_production f JOIN dim_plant p USING(plant_key) GROUP BY p.plant_id ORDER BY actual_units DESC;
-- Shift quality
SELECT s.shift_name, SUM(f.actual_units) actual_units, SUM(f.defective_units) defects, ROUND(100*SUM(f.defective_units)/NULLIF(SUM(f.actual_units),0),2) defect_pct FROM fact_production f JOIN dim_shift s USING(shift_key) GROUP BY s.shift_name;
