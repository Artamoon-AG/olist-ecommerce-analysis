--рейтинг товарных категорий по выручке
select COALESCE(ct.product_category_name_english, p.product_category_name) AS category, sum(oi.price) as revenue, RANK() OVER (ORDER BY sum(oi.price) DESC) AS category_rank
from products p 
join order_items oi  on oi.product_id = p.product_id 
left join category_translation ct on ct.product_category_name = p.product_category_name 
join orders o  on o.order_id  = oi.order_id 
where o.order_status = 'delivered'
group by category;

--динамика выручки по месяцам
with revenue as (
select DATE_TRUNC('month', o.order_purchase_timestamp) as month, SUM(oi.price) as revenue, LAG(SUM(oi.price)) OVER (ORDER BY DATE_TRUNC('month', o.order_purchase_timestamp)) 
as previous_month_revenue
from orders o 
join order_items oi  on oi.order_id = o.order_id 
WHERE o.order_status = 'delivered'
group by month
)
select *, revenue - previous_month_revenue as revenue_change, round(((revenue - previous_month_revenue) / NULLIF(previous_month_revenue, 0) * 100), 2) as revenue_change_pct
from revenue 
order by month;

--самый дорогой заказ каждого клиента
with customer_orders as (select c.customer_unique_id, o.order_id, sum(oi.price) as order_revenue
from customers c  
join orders o on o.customer_id = c.customer_id 
join order_items oi  on oi.order_id  = o.order_id 
WHERE o.order_status = 'delivered'
group by c.customer_unique_id, o.order_id
),
ranked_orders as (select *, ROW_NUMBER() OVER (PARTITION BY customer_unique_id ORDER BY order_revenue DESC) AS order_rank
from customer_orders)
select * from ranked_orders 
WHERE order_rank = 1
