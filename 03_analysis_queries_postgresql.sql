-- PostgreSQL | ARDEN HOTEL analysis query pack
-- Occupancy, ADR, RevPAR and revenue
SELECT month, available_room_nights, rooms_sold,
 ROUND(100.0*rooms_sold/NULLIF(available_room_nights,0),2) AS occupancy_pct,
 ROUND(room_revenue/NULLIF(rooms_sold,0),0) AS adr_idr,
 ROUND(room_revenue/NULLIF(available_room_nights,0),0) AS revpar_idr,
 room_revenue+fnb_revenue+other_revenue AS total_revenue
FROM public.monthly_operations ORDER BY month;

-- Budget vs actual by expense category
SELECT expense_category, SUM(budget_amount) AS total_budget,
 SUM(actual_amount) AS total_actual, SUM(actual_amount-budget_amount) AS variance_idr,
 ROUND(100.0*SUM(actual_amount-budget_amount)/NULLIF(SUM(budget_amount),0),2) AS variance_pct
FROM public.monthly_expenses GROUP BY expense_category ORDER BY variance_idr DESC;

-- Monthly financial performance (simplified operating result, not audited EBITDA/GOP)
WITH costs AS (
 SELECT month, SUM(budget_amount) AS budget_cost, SUM(actual_amount) AS actual_cost
 FROM public.monthly_expenses GROUP BY month
)
SELECT o.month, o.room_revenue+o.fnb_revenue+o.other_revenue AS total_revenue,
 c.budget_cost,c.actual_cost,
 (o.room_revenue+o.fnb_revenue+o.other_revenue)-c.actual_cost AS simplified_operating_result,
 ROUND(100.0*((o.room_revenue+o.fnb_revenue+o.other_revenue)-c.actual_cost)/
 NULLIF(o.room_revenue+o.fnb_revenue+o.other_revenue,0),2) AS simplified_operating_margin_pct
FROM public.monthly_operations o JOIN costs c USING(month) ORDER BY o.month;

-- Monthly expense outliers: actual > budget by more than 10%
SELECT month,expense_category,budget_amount,actual_amount,
 actual_amount-budget_amount AS variance_idr,
 ROUND(100.0*(actual_amount-budget_amount)/NULLIF(budget_amount,0),2) AS variance_pct
FROM public.monthly_expenses WHERE actual_amount>budget_amount*1.10
ORDER BY variance_pct DESC;

-- Month-over-month revenue movement
WITH rev AS (
 SELECT month,room_revenue+fnb_revenue+other_revenue AS total_revenue
 FROM public.monthly_operations
)
SELECT month,total_revenue,LAG(total_revenue) OVER(ORDER BY month) AS previous_month,
 total_revenue-LAG(total_revenue) OVER(ORDER BY month) AS mom_change_idr,
 ROUND(100.0*(total_revenue-LAG(total_revenue) OVER(ORDER BY month))/
 NULLIF(LAG(total_revenue) OVER(ORDER BY month),0),2) AS mom_change_pct
FROM rev ORDER BY month;

-- Year-over-year by calendar month
WITH rev AS (
 SELECT EXTRACT(MONTH FROM month)::int AS month_number,
 EXTRACT(YEAR FROM month)::int AS year_number,
 room_revenue+fnb_revenue+other_revenue AS total_revenue
 FROM public.monthly_operations
)
SELECT c.month_number,c.total_revenue AS revenue_2026,p.total_revenue AS revenue_2025,
 ROUND(100.0*(c.total_revenue-p.total_revenue)/NULLIF(p.total_revenue,0),2) AS yoy_change_pct
FROM rev c JOIN rev p ON c.month_number=p.month_number
WHERE c.year_number=2026 AND p.year_number=2025 ORDER BY c.month_number;
