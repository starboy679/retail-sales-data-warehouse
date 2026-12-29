SELECT d.year_no, d.month_no, SUM(f.sales_amount) AS total_sales
FROM gold.fact_sales f
JOIN gold.dim_date d USING (date_key)
GROUP BY d.year_no, d.month_no
ORDER BY d.year_no, d.month_no