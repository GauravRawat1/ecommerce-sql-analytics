use ecommerce;

#1. total customers
select
count(customer_id) as total_customers
from customers;

#2. customers by location
select
city,
count(customer_id) as customers
from customers
group by city
order by customers desc;

#3. top spending customers
select
c.customer_name,
sum(o.sales_amount) as total_spending
from customers c
join orders o
on c.customer_id = o.customer_id
group by c.customer_name
order by total_spending desc
limit 10;

#4. number of order per coustomer
select
c.customer_name,
count(o.order_id) as total_orders
from customers c
join orders o
on c.customer_id = o.customer_id
group by c.customer_name
order by total_orders desc
limit 10;

#5. avg customer spending
select
round(avg(customer_total),2)
as avg_csutomer_spending
from (
    select
    customer_id,
    sum(sales_amount) as customer_total
    from orders
    group by customer_id
) t;

#6. new customers by month
select
month(signup_date) as month,
count(customer_id) as new_customers
from customers
group by month(signup_date)
order by month;

#7. repeat customers
select
customer_id,
count(order_id) as purchases
from orders
group by customer_id
having count(order_id) > 1;

#8. customer revenue fuction
select
customer_id,
total_spending,
rank() over(order by total_spending desc)
as customer_rank
from (
    select
    customer_id,
    sum(sales_amount) as total_spending
    from orders
    group by customer_id
)t;

#9. customer segmentation
select
customer_id,
sum(sales_amount) as spending,
case
when sum(sales_amount) > 50000
then 'Premium+ Customer'
when sum(sales_amount) > 20000
then 'Premium Customer'
else 'Regular Customer'
end as segment
from orders
group by customer_id;