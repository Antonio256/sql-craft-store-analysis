-- Retrieve full names and city
query_1 = '''
    SELECT first_name, last_name, city 
    FROM customers
'''

-- list of products whose price is greater than 30,000 UGX
query_for_products = '''
SELECT product_name FROM products
WHERE price > 30000.0
'''

--  query to find the total number of orders placed
query_total_orders = '''
SELECT
COUNT (*) AS total_number_of_orders
FROM orders
'''

-- query that shows the order_id, the customer's first_name, and the product_name for every order.
query_join = '''
SELECT
  orders.order_id,
  customers.first_name,
  products.product_name
FROM
  orders
INNER JOIN
  customers ON orders.customer_id = customers.customer_id
INNER JOIN
  products ON orders.product_id = products.product_id
'''


-- # query to find out how many orders each customer has placed
querry_agg = '''
SELECT
  customers.first_name,
  COUNT(orders.product_id) AS total_orders
FROM
  customers
INNER JOIN
  orders
ON
  orders.customer_id = customers.customer_id
INNER JOIN
  products
ON
orders.product_id = products.product_id
GROUP BY customers.first_name
'''

-- query to calculate the total revenue for each order line
query_revenue = '''
SELECT
  orders.order_id,
  product_name,
  products.price * orders.quantity AS total_price
FROM
  orders
INNER JOIN
  products ON orders.product_id = products.product_id
'''

--  query that lists each customer's full name and the total amount of money they have spent in the store

query_total_revenue_by_individual_customer = '''
SELECT
  customers.first_name,
  customers.last_name,
  SUM(orders.quantity * products.price) AS total_revenue
FROM
  customers 
INNER JOIN
  orders  
ON 
  customers.customer_id = orders.customer_id
INNER JOIN
  products 
ON 
  orders.product_id = products.product_id
GROUP BY
   customers.customer_id, customers.first_name, customers.last_name
ORDER BY
  total_revenue DESC;
'''



