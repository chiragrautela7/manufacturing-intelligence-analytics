USE manufacturing_intelligence;
-- Monthly running production total using a CTE and window function
WITH monthly AS (SELECT DATE_FORMAT(production_date,'%Y-%m') month, SUM(actual_units) actual_units FROM fact_production GROUP BY DATE_FORMAT(production_date,'%Y-%m')) SELECT month, actual_units, SUM(actual_units) OVER(ORDER BY month) running_total FROM monthly ORDER BY month;
-- Month-over-month change
WITH monthly AS (SELECT DATE_FORMAT(production_date,'%Y-%m') month, SUM(actual_units) actual_units FROM fact_production GROUP BY DATE_FORMAT(production_date,'%Y-%m')) SELECT month, actual_units, LAG(actual_units) OVER(ORDER BY month) previous_month, actual_units-LAG(actual_units) OVER(ORDER BY month) change_units FROM monthly;
-- Top defect products
SELECT p.product_id, SUM(f.defective_units) defects, SUM(f.actual_units) actual_units FROM fact_production f JOIN dim_product p USING(product_key) GROUP BY p.product_id ORDER BY defects DESC LIMIT 10;
