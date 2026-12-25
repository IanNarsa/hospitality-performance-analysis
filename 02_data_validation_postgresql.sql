-- Expected: 24 monthly rows, 144 expense rows, zero rows in exception queries.
SELECT COUNT(*) AS operation_rows, MIN(month), MAX(month) FROM public.monthly_operations;
SELECT COUNT(*) AS expense_rows, COUNT(DISTINCT expense_category) AS categories FROM public.monthly_expenses;
SELECT month, COUNT(*) FROM public.monthly_operations GROUP BY month HAVING COUNT(*)>1;
SELECT month, expense_category, COUNT(*) FROM public.monthly_expenses GROUP BY month, expense_category HAVING COUNT(*)>1;
SELECT o.month FROM public.monthly_operations o LEFT JOIN public.monthly_expenses e USING(month)
GROUP BY o.month HAVING COUNT(e.expense_category)<>6;
SELECT * FROM public.monthly_operations
WHERE available_room_nights<=0 OR rooms_sold<0 OR rooms_sold>available_room_nights
OR room_revenue<0 OR fnb_revenue<0 OR other_revenue<0;
SELECT e.* FROM public.monthly_expenses e LEFT JOIN public.monthly_operations o USING(month)
WHERE o.month IS NULL;
