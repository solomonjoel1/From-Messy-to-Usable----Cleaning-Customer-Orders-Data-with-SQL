SELECT * FROM customers_cleaned LIMIT 100;
SELECT * FROM orders_cleaned LIMIT 100;
SELECT * FROM products_cleaned LIMIT 100;


SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
ORDER BY table_name;