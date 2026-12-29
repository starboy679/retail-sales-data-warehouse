DROP SCHEMA IF EXISTS bronze CASCADE;

CREATE SCHEMA bronze;


CREATE TABLE bronze.customers (
	customer_id TEXT, customer_name TEXT, city TEXT
);
CREATE TABLE bronze.products (
	product_id TEXT, product_name TEXT, category TEXT, unit_price TEXT
);
CREATE TABLE bronze.sales (
	order_id TEXT, line_no TEXT, order_date TEXT,
	customer_id TEXT, product_id TEXT, quantity TEXT,
	unit_price TEXT
);

COPY bronze.customers FROM 'E:/projects/retail/retail/customers.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

COPY bronze.products FROM 'E:/projects/retail/retail/products.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

COPY bronze.sales FROM 'E:/projects/retail/retail/sales.csv'
WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');

SELECT 'customers' AS table_name, COUNT(*) AS row_count FROM bronze.customers
UNION ALL SELECT 'products', COUNT(*) FROM bronze.products
UNION ALL SELECT 'sales', COUNT(*) FROM bronze.sales;
