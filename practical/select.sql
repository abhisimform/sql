USE practical;

-- Fetch all the User order list (Customer name, Product names, Order Date, Expected delivery date)
SELECT 
    u.name AS customer_name,
    GROUP_CONCAT(p.name) AS product_names,
    o.order_date,
    o.status,
    CASE
        WHEN o.status = 'Delivered' THEN 'Already Delivered'
        ELSE CONCAT(DATEDIFF(o.expected_delivery_date, o.order_date), ' days')
    END AS delivery_in_days
FROM orders o
JOIN users u ON o.user_id = u.id
JOIN order_details od ON o.id = od.order_id
JOIN products p ON od.product_id = p.id
GROUP BY o.id, u.name, o.order_date, o.expected_delivery_date
ORDER BY o.order_date;

-- Fetch All Undelivered Orders
SELECT 
    o.id AS order_id,
    u.name AS customer_name,
    o.order_date,
    o.status,
    o.final_amount,
    o.expected_delivery_date
FROM orders o
JOIN users u ON o.user_id = u.id
WHERE o.status != 'Delivered';

-- Fetch 5 Most Recent Orders
SELECT 
    o.id AS order_id,
    u.name AS customer_name,
    o.order_date,
    o.status,
    o.final_amount
FROM orders o
JOIN users u ON o.user_id = u.id
ORDER BY o.order_date DESC
LIMIT 5;

-- Top 5 Active Users (Most Orders)
SELECT 
    u.id,
    u.name,
    COUNT(o.id) AS total_orders
FROM users u
JOIN orders o ON u.id = o.user_id
GROUP BY u.id, u.name
ORDER BY total_orders DESC
LIMIT 5;

-- Inactive Users (No Orders)
SELECT 
    u.id,
    u.name
FROM users u
LEFT JOIN orders o ON u.id = o.user_id
WHERE o.id IS NULL;

-- Top 5 Most Purchased Products
SELECT 
    p.id,
    p.name,
    COUNT(od.product_id) AS purchase_count
FROM products p
JOIN order_details od ON p.id = od.product_id
GROUP BY p.id, p.name
ORDER BY purchase_count DESC
LIMIT 5;

-- Most Expensive & Cheapest Orders
WITH order_totals AS(
	SELECT o.id AS order_id, u.name AS customer_name, sum(od.total_price) AS total_amount
	FROM orders o
	JOIN users u ON o.user_id = u.id
	JOIN order_details od ON o.id = od.order_id
	GROUP BY o.id, u.name
)(
	SELECT *, 'expensive' AS TYPE
	FROM order_totals
	ORDER BY total_amount DESC
	LIMIT 1
)
UNION ALL
(
	SELECT *, 'cheapest' AS TYPE
	FROM order_totals
	ORDER BY total_amount ASC
	LIMIT 1
);


















SELECT 'Undelivered Orders' AS report_type, o.id AS order_id, u.name AS user_name, o.order_date, o.status, o.total_amount, o.final_amount, o.expected_delivery_date
FROM orders o
JOIN users u ON o.user_id = u.id
WHERE o.status != 'Delivered'

UNION ALL

SELECT '5 Most Recent Orders' AS report_type, o.id AS order_id, u.name AS user_name, o.order_date, o.status, o.total_amount, o.final_amount, o.expected_delivery_date
FROM orders o
JOIN users u ON o.user_id = u.id
ORDER BY o.order_date DESC
LIMIT 5

UNION ALL

SELECT 'Top 5 Active Users' AS report_type, u.id AS order_id, u.name AS user_name, NULL AS order_date, NULL AS status, NULL AS total_amount, NULL AS final_amount, NULL AS expected_delivery_date
FROM users u
JOIN orders o ON u.id = o.user_id
GROUP BY u.id
ORDER BY COUNT(o.id) DESC
LIMIT 5


select u.name AS user_name, count(*)  
from users u
join orders o on u.id = o.user_id
group by u.id
order by count(o.id) desc
limit 5;

UNION ALL

SELECT 'Inactive Users' AS report_type, u.id AS order_id, u.name AS user_name, NULL AS order_date, NULL AS status, NULL AS total_amount, NULL AS final_amount, NULL AS expected_delivery_date
FROM users u
LEFT JOIN orders o ON u.id = o.user_id
WHERE o.id IS NULL

UNION ALL

select p.name, count(p.id)
from order_details od 
join products p on od.product_id = p.id
group by p.id 
order by count(p.id) desc
limit 5;


SELECT 'Top 5 Most Purchased Products' AS report_type, p.id AS order_id, p.name AS user_name, NULL AS order_date, NULL AS status, NULL AS total_amount, NULL AS final_amount, NULL AS expected_delivery_date
FROM products p
JOIN order_details od ON p.id = od.product_id
GROUP BY p.id
ORDER BY COUNT(od.id) DESC
LIMIT 5

UNION ALL


select * from orders;
select o.user_id, count(*) from orders o group by o.user_id;
select price, cost_price from products;
select * from order_details;


(select od.id, od.order_id, (p.price * od.quantity) as total_order_price
from order_details od 
join products p on od.product_id = p.id
order by od.total_price
limit 1)
union all
(select od.id, od.order_id, (p.price * od.quantity) as total_order_price
from order_details od 
join products p on od.product_id = p.id
order by od.total_price desc
limit 1);



with order_totals as (
    select   
        o.id as order_id,
        u.name as customer_name,
        sum(od.total_price) as total_amount
    from orders o
    join users u on o.user_id = u.id
    join order_details od on o.id = od.order_id
    group by o.id, u.name
)(
    select *, 'expensive' as type
    from order_totals
    order by total_amount desc
    limit 1
)
union all
(
    select *, 'cheapest' as type
    from order_totals
    order by total_amount asc
    limit 1
);