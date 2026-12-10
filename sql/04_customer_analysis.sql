with total_customers as (
select COUNT(DISTINCT c.customer_unique_id) total_customers
from customers c 
),
repeat_customers as (
select count(*) repeat_customers from (select c.customer_unique_id 
from customers c  
join orders o  on o.customer_id  = c.customer_id 
group by c.customer_unique_id 
having count(DISTINCT o.order_id) >= 2) as repeat_customers
)
select tc.total_customers, rc.repeat_customers, ROUND(
    rc.repeat_customers::NUMERIC
    / tc.total_customers * 100,
    2
) as repeat_customer_rate
from total_customers tc 
cross join repeat_customers rc



--География 
select customer_state, count(DISTINCT customer_unique_id) as customers_count
from customers c 
group by c.customer_state 
order by customers_count desc 
limit 10;