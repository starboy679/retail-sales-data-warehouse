DROP SCHEMA IF EXISTS silver CASCADE;
CREATE SCHEMA silver;

CREATE TABLE silver.customers AS
SELECT DISTINCT
    customer_id::INT AS customer_id,
    INITCAP(TRIM(customer_name)) AS customer_name,
    COALESCE(NULLIF(TRIM(city), ''), 'Unknown') AS city
FROM bronze.customers;

CREATE TABLE silver.products AS
SELECT
    product_id::INT AS product_id,
    TRIM(product_name) AS product_name,
    TRIM(category) AS category,
    unit_price::NUMERIC(10,2) AS unit_price
FROM bronze.products;

CREATE TABLE silver.sales AS
SELECT DISTINCT
    order_id::INT AS order_id,
    line_no::INT AS line_no,
    order_date::DATE AS order_date,
    customer_id::INT AS customer_id,
    product_id::INT AS product_id,
    quantity::INT AS quantity,
    unit_price::NUMERIC(10,2) AS unit_price
FROM bronze.sales;

SELECT 'customers' AS check_name, COUNT(*) AS result FROM silver.customers
UNION ALL SELECT 'products', COUNT(*) FROM silver.products
UNION ALL SELECT 'sales', COUNT(*) FROM silver.sales
UNION ALL SELECT 'missing_quantity', COUNT(*) FROM silver.sales WHERE quantity IS NULL
UNION ALL SELECT 'unknown_customer_rows', COUNT(*)
FROM silver.sales s
LEFT JOIN silver.customers c ON c.customer_id = s.customer_id
WHERE c.customer_id IS NULL;