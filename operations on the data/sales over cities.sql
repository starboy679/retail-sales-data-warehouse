SELECT c.city, COUNT(DISTINCT f.order_id) AS orders, SUM(f.sales_amount) AS total_sales
FROM gold.fact_sales f
JOIN gold.dim_customer c USING (customer_key)
GROUP BY c.city
ORDER BY total_sales DESC;