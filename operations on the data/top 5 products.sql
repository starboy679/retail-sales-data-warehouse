SELECT p.product_name, p.category, SUM(f.sales_amount) AS total_sales
FROM gold.fact_sales f
JOIN gold.dim_product p USING (product_key)
GROUP BY p.product_name, p.category
ORDER BY total_sales DESC
LIMIT 5;