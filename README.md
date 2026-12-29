# Retail Sales Data Warehouse

A small end-to-end data warehouse project: raw CSV files are loaded into PostgreSQL, cleaned, modeled as a star schema, and visualized in Power BI.

> The data is **synthetic**, generated for practice, with data quality problems added on purpose.

## Tools

- PostgreSQL (pgAdmin)
- SQL
- Power BI Desktop (DAX)

## Architecture

```
CSV files  ->  Bronze (raw)  ->  Silver (clean)  ->  Gold (star schema)  ->  Power BI
```

| Layer | Purpose |
|---|---|
| Bronze | Raw data loaded as text, with no changes |
| Silver | Duplicates removed, names cleaned, data types fixed |
| Gold | Fact and dimension tables ready for analysis |

## Source data

| File | Rows | Content |
|---|---|---|
| `customers.csv` | 205 | Customers and cities |
| `products.csv` | 15 | Products and prices |
| `sales.csv` | 4,942 | Order lines for 2025 and 2026 |

## Data cleaning

| Problem | Solution |
|---|---|
| Duplicate customers (5) and sales lines (40) | Removed with `SELECT DISTINCT` |
| Extra spaces and uppercase names | `TRIM` and `INITCAP` |
| Missing cities | Set to `Unknown` |
| Missing quantities (30 lines) | Kept as `NULL`, not guessed |
| Sales for customers not in the customer file (15 lines) | Linked to an `Unknown` customer (key `-1`) |

## Data model

```
             dim_customer
                  |
dim_date ---- fact_sales ---- dim_product
```

The grain of `fact_sales` is one order line.

## Validation

| Check | Result |
|---|---|
| Rows in `fact_sales` | 4,902 |
| Total sales in Silver | 2,613,993.76 |
| Total sales in Gold | 2,613,993.76 |

Lines with a missing quantity have no sales amount, so they are not part of the totals.

## Dashboard

![Dashboard](dashboard.png)

- Total sales, number of orders and average order value
- Sales by month, product and city
- Filters for year and category

## How to run

1. Create a database: `CREATE DATABASE retail_dwh;`
2. Edit the CSV paths in `bronze.sql` to match your machine.
3. Run `bronze.sql`, `silver.sql` and `gold.sql` in that order.
4. Open `retail_dashboard.pbix` and update the data source if needed.

## Project structure

```
├── data/
│   ├── customers.csv
│   ├── products.csv
│   └── sales.csv
├── operations/
│   ├── monthly sales.sql
|   |── top 10 customers.sql
│   ├── sales over cities.sql
│   └── top 5 products.sql
├── bronze.sql
├── silver.sql
├── gold.sql
├── retail_dashboard.pbix
├── dashboard.png
└── README.md
```

## Future improvements

- Incremental loading
- Slowly Changing Dimensions (SCD Type 2)
- Stored procedures to automate the ETL
