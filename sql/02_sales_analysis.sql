--Выручка по месяцам

select DATE_TRUNC('month', o.order_purchase_timestamp), SUM(oi.price)
FROM orders o
JOIN order_items oi
    ON oi.order_id = o.order_id 
WHERE o.order_status  = 'delivered'
GROUP BY DATE_TRUNC('month', o.order_purchase_timestamp)
ORDER BY DATE_TRUNC('month', o.order_purchase_timestamp);


--Количество заказов и средний чек

select DATE_TRUNC('month', o.order_purchase_timestamp), COUNT(DISTINCT o.order_id), ROUND(SUM(oi.price) / COUNT(DISTINCT o.order_id), 2) AS average_order_value
FROM orders o
JOIN order_items oi
    ON oi.order_id = o.order_id 
WHERE o.order_status  = 'delivered'
GROUP BY DATE_TRUNC('month', o.order_purchase_timestamp)
ORDER BY DATE_TRUNC('month', o.order_purchase_timestamp);