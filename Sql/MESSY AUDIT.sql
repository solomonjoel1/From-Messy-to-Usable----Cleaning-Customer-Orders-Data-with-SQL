-- How many NULLs in customers?
SELECT
  COUNT(*) AS total,
  COUNT(*) - COUNT(first_name) AS null_first_name,
  COUNT(*) - COUNT(mobile_number) AS null_mobile,
  COUNT(*) - COUNT(email) AS null_email,
  COUNT(*) - COUNT(city) AS null_city,
  COUNT(*) - COUNT(state) AS null_state
FROM customers;

-- Duplicate emails?
SELECT LOWER(TRIM(email)) AS email, COUNT(*) AS cnt
FROM customers
WHERE email IS NOT NULL
GROUP BY LOWER(TRIM(email))
HAVING COUNT(*) > 1
ORDER BY cnt DESC;

-- Duplicate customer_id?
SELECT customer_id, COUNT(*) FROM customers
GROUP BY customer_id HAVING COUNT(*) > 1;

-- Messy city / state values
SELECT DISTINCT city, state FROM customers ORDER BY 1 LIMIT 30;

-- Orders: NULLs and bad quantities
SELECT
  COUNT(*) AS total,
  COUNT(*) - COUNT(customer_id) AS null_customer,
  COUNT(*) - COUNT(product_id) AS null_product,
  COUNT(*) - COUNT(quantity) AS null_qty,
  SUM(CASE WHEN quantity <= 0 THEN 1 ELSE 0 END) AS zero_or_negative_qty,
  SUM(CASE WHEN delivery_date < order_date THEN 1 ELSE 0 END) AS delivery_before_order,
  SUM(CASE WHEN delivery_date IS NULL THEN 1 ELSE 0 END) AS null_delivery
FROM orders;

-- Orphan orders: order with no customer
SELECT COUNT(*) AS orphan_customer_orders
FROM orders o
LEFT JOIN customers c ON o.customer_id = c.customer_id
WHERE o.customer_id IS NOT NULL AND c.customer_id IS NULL;

-- Orphan orders: order with no product
SELECT COUNT(*) AS orphan_product_orders
FROM orders o
LEFT JOIN products p ON o.product_id = p.product_id
WHERE o.product_id IS NOT NULL AND p.product_id IS NULL;

-- Messy payment & status
SELECT DISTINCT payment_method FROM orders;
SELECT DISTINCT order_status FROM orders;

-- Wrong total_amount?
SELECT COUNT(*) AS wrong_total
FROM orders
WHERE total_amount IS NULL
   OR total_amount <> quantity * unit_price;

-- Wrong unit_price vs products table?
SELECT COUNT(*) AS wrong_price
FROM orders o
JOIN products p ON o.product_id = p.product_id
WHERE o.unit_price <> p.unit_price;