# Pharmacy Sales Analytics Warehouse

A dbt + DuckDB data warehouse for analyzing pharmacy sales, customer behavior, and order fulfillment metrics.

## Project Structure
- **seeds/** - Raw reference data (customers, orders, order_items)
- **models/staging/** - Cleaned, deduplicated views of raw data
- **models/marts/** - Aggregated fact tables for analytics

## Getting Started

```bash
conda activate dbt-env
dbt seed
dbt run
dbt test
```

## Key Models
- stg_customers: Clean customer dimension
- stg_orders: Clean order transactions
- stg_order_items: Clean line-item detail
- fct_orders: Aggregated order metrics (revenue, status)

## Built with
- dbt 1.11.11
- DuckDB 1.5.3
- Python 3.12
