SELECT o1.order_id, o1.customer_id, o1.order_date, 
       LAG(o1.order_total, 1, 0) OVER (PARTITION BY o1.customer_id ORDER BY o1.order_date) AS prev_order_total,
       o1.order_total - LAG(o1.order_total, 1, 0) OVER (PARTITION BY o1.customer_id ORDER BY o1.order_date) AS order_diff,
       o2.order_id AS prev_order_id, o2.order_date AS prev_order_date
FROM orders o1
LEFT JOIN orders o2 ON o1.customer_id = o2.customer_id AND o2.order_date = (SELECT MAX(order_date) 
                                                                           FROM orders o3 
                                                                           WHERE o3.customer_id = o1.customer_id AND o3.order_date < o1.order_date)
WHERE o1.order_total > 100
ORDER BY o1.customer_id, o1.order_date

SELECT o1.order_id, o1.customer_id, o1.order_date, 
       LAG(o1.order_total, 1, 0) OVER (PARTITION BY o1.customer_id ORDER BY o1.order_date) AS prev_order_total,
       o1.order_total - LAG(o1.order_total, 1, 0) OVER (PARTITION BY o1.customer_id ORDER BY o1.order_date) AS order_diff
FROM orders o1
LEFT JOIN (
  SELECT customer_id, MAX(order_date) AS max_date
  FROM orders
  GROUP BY customer_id
) o2 ON o1.customer_id = o2.customer_id AND o1.order_date = o2.max_date
WHERE o1.order_total > 50
ORDER BY o1.customer_id, o1.order_date

SELECT o1.order_id, o1.customer_id, o1.order_date, 
       LAG(o1.order_total, 1, 0) OVER (PARTITION BY o1.customer_id ORDER BY o1.order_date) AS prev_order_total,
       o1.order_total - LAG(o1.order_total, 1, 0) OVER (PARTITION BY o1.customer_id ORDER BY o1.order_date) AS order_diff
FROM orders o1
LEFT JOIN (
  SELECT customer_id, order_date, order_total,
  LAG(order_total, 1, 0) OVER (PARTITION BY customer_id ORDER BY order_date) AS prev_order_total
  FROM orders
) o2 ON o1.customer_id = o2.customer_id AND o1.order_date = o2.order_date
WHERE o1.order_total > 200
ORDER BY o1.customer_id, o1.order_date

SELECT o1.order_id, o1.customer_id, o1.order_date, 
       LAG(o1.order_total, 1, 0) OVER (PARTITION BY o1.customer_id ORDER BY o1.order_date) AS prev_order_total,
       o1.order_total - LAG(o1.order_total, 1, 0) OVER (PARTITION BY o1.customer_id ORDER BY o1.order_date) AS order_diff
FROM orders o1
LEFT JOIN orders o2 ON o1.customer_id = o2.customer_id AND o2.order_date = (SELECT MAX(order_date) 
                                                                           FROM orders o3 
                                                                           WHERE o3.customer_id = o1.customer_id AND o3.order_date < o1.order_date)
LEFT JOIN (
  SELECT customer_id, order_date, order_total,
  LAG(order_total, 1, 0) OVER (PARTITION BY customer_id ORDER BY order_date) AS prev_order_total
  FROM orders
) o3 ON o1.customer_id = o3.customer_id AND o1.order_date = o3.order_date
WHERE o1.order_total > 150
ORDER BY o1.customer_id, o1.order_date

SELECT o1.order_id, o1.customer_id, o1.order_date, 
       LAG(o1.order_total, 1, 0) OVER (PARTITION BY o1.customer_id ORDER BY o1.order_date) AS prev_order_total,
       o1.order_total - LAG(o1.order_total, 1, 0) OVER (PARTITION BY o1.customer_id ORDER BY o1.order_date) AS order_diff,
       o2.order_id AS prev_order_id, o2.order_date AS prev_order_date,
       o3.order_id AS next_order_id, o3.order_date AS next_order_date
FROM orders o1
LEFT JOIN orders o2 ON o1.customer_id = o2.customer_id AND o2.order_date = (SELECT MAX(order_date) 
                                                                           FROM orders o4 
                                                                           WHERE o4.customer_id = o1.customer_id AND o4.order_date < o1.order_date)
LEFT JOIN orders o3 ON o1.customer_id = o3.customer_id AND o3.order_date = (SELECT MIN(order_date) 
                                                                           FROM orders o4 
                                                                           WHERE o4.customer_id = o1.customer_id AND o4.order_date > o1.order_date)
WHERE o1.order_total > 100
ORDER BY o1.customer_id, o1.order_date