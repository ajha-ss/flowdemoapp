# Flow Demo App

A small e-commerce backend used to demonstrate database migration workflows.
It includes PostgreSQL **tables, views, a materialized view, functions, and triggers**.

## Prerequisites

- Docker
- Python 3.9+

## 1. Start PostgreSQL

```bash
docker run -d --name flowdemo-pg \
  -e POSTGRES_USER=postgres \
  -e POSTGRES_PASSWORD=postgres \
  -e POSTGRES_DB=flowdemo \
  -p 5432:5432 \
  postgres:16
```

## 2. Load Database Objects

Run the SQL files in order (schema first, then dependent objects):

```bash
psql -h localhost -U postgres -d flowdemo -f db/schema.sql
psql -h localhost -U postgres -d flowdemo -f db/functions.sql
psql -h localhost -U postgres -d flowdemo -f db/triggers.sql
psql -h localhost -U postgres -d flowdemo -f db/views.sql
psql -h localhost -U postgres -d flowdemo -f db/seed.sql
```

## 3. Install Python Dependencies

```bash
pip install -r requirements.txt
```

## 4. Run the App

```bash
python -m app.main
```

The script lists users, creates a sample order, and prints the
`user_total_spend` and `product_sales_summary` views.

## Project Structure

```
db/
  schema.sql      – tables, indexes, constraints
  views.sql       – views and materialized view
  functions.sql   – PL/pgSQL functions
  triggers.sql    – trigger functions and triggers
  seed.sql        – sample data

app/
  db.py           – database connection helper
  order_service.py – order and product query functions
  main.py         – CLI demo script
```

## Database Objects

| Type              | Name                         |
|-------------------|------------------------------|
| Table             | users, products, orders, order_items, inventory, payments |
| View              | user_total_spend, product_sales_summary |
| Materialized View | daily_sales_summary          |
| Function          | get_user_order_count, calculate_order_total |
| Trigger           | update_order_total, reduce_inventory_after_order |
