--какие категории товаров приносят маркетплейсу больше всего выручки?

select COALESCE(ct.product_category_name_english, p.product_category_name) category, SUM(oi.price) revenue, COUNT(*) items_sold
from products p 
left join category_translation ct  on ct.product_category_name  = p.product_category_name 
join order_items oi  on oi.product_id  = p.product_id 
join orders o on O.order_id = oi.order_id 
where o.order_status  = 'delivered'
GROUP by category
order by  revenue desc;


--какие категории имеют самую высокую среднюю стоимость одной проданной товарной позиции?

select COALESCE(ct.product_category_name_english, p.product_category_name) category, SUM(oi.price) revenue, COUNT(*) items_sold, ROUND(SUM(oi.price)/COUNT(*), 2)  as avg_item_price
from products p 
left join category_translation ct  on ct.product_category_name  = p.product_category_name 
join order_items oi  on oi.product_id  = p.product_id 
join orders o on O.order_id = oi.order_id 
where o.order_status  = 'delivered'
GROUP by category
order by  avg_item_price desc;