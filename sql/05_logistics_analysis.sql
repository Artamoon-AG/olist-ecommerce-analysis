--Логистика
select ROUND(AVG(EXTRACT(EPOCH FROM (order_delivered_customer_date - order_purchase_timestamp)) / 86400.0), 2) AS avg_delivery_days
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL;


--Во время или нет 
select CASE
    WHEN order_delivered_customer_date <= order_estimated_delivery_date
        THEN 'On time'
    ELSE 'Late'
end as time, COUNT(*) AS orders_count from orders o 
where o.order_status = 'delivered' and  order_delivered_customer_date IS NOT NULL
and order_estimated_delivery_date IS NOT NULL
group by time

--Среднее количество дней опоздания
select round(AVG(extract(EPOCH from(order_delivered_customer_date - order_purchase_timestamp)) / 86400.0), 2) as avg_delay_days
from orders o 
where o.order_status = 'delivered' and  order_delivered_customer_date IS NOT NULL
and order_estimated_delivery_date IS NOT null and order_delivered_customer_date > order_estimated_delivery_date;



--Статусы заказов 
select order_status, count(*) 
from orders o 
group by order_status
order by count(*) desc;