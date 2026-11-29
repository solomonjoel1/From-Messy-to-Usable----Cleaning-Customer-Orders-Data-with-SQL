# Messy Data Cleaning with PostgreSQL

Cleaned a messy Nigerian e-commerce dataset with 200 customers, 1,020 orders, and 50 products.

## The Mess I Found
- Duplicate customers with same full name
- City / State mismatch (e.g. `Lekki - Abuja`)
- Duplicate order rows
- Invalid quantities (0, negative, 999)
- Wrong total_amount (quantity * price didn't match)
- Inconsistent payment_method (`Cash`, `cash`, `CASH`)
- Delivery date before order date

## What I Did
1. Created `customers_cleaned`, `orders_cleaned`, `products_cleaned` - never touched raw tables
2. Deduplicated by full name - 200 unique customers
3. Fixed City -> State mapping: `Lekki/Ikeja -> Lagos`, `Abuja -> FCT`, `Ibadan -> Oyo`, etc.
4. Removed invalid quantities and fixed `total_amount = quantity * unit_price`
5. Standardized `payment_method` and `order_status`
6. Removed duplicate orders with `ROW_NUMBER() OVER (PARTITION BY ...)`

## Tools
PostgreSQL | DBeaver | SQL | GitHub

## Key Queries
See `sql/` folder for full cleaning scripts.
