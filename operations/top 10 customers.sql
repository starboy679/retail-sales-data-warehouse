SELECT c.customer_id, c.customer_name, c.city, SUM(f.sales_amount) AS total_sales
FROM gold.fact_sales f
JOIN gold.dim_customer c USING (customer_key)
WHERE f.customer_key <> -1
GROUP BY c.customer_key, c.customer_id, c.customer_name, c.city
ORDER BY total_sales DESC
LIMIT 10;