use ecommerce;

#1. total sales overview
select
sum(sales_amount) as total_revenue,
count(order_id) as total_orders,
sum(quantity) as total_quantity_sold
from orders;

#2. average order value
select 
round(avg(sales_amount),2) as avergae_order_value
from orders;

#3. monthly revenue trend
select
month(order_date) as month,
sum(sales_amount) as revenue
from orders
group by month(order_date)
order by month;

#4. yearly revenue trend
select
year(order_date) as year,
sum(sales_amount) as revenue
from orders
group by year (order_date)
order by year;

#5. category performence
select
p.category,
sum(o.sales_amount) as revenue
from orders o
join products p
on o.product_id = p.product_id
group by p.category
order by revenue desc;

#6. top selling product
select
p.product_name,
sum(o.quantity) as units_sold,
sum(o.sales_amount) as revenue
from orders o
join products p
on o.product_id = p.product_id
group by p.product_name
order by revenue desc
limit 10;

#7. sales quantity analysis
select
p.product_name,
sum(o.quantity) as total_quantity
from orders o
join products p
on o.product_id = p.product_id
group by p.product_name
order by total_quantity desc
limit 10;

#8. highest value orders
select *
from orders
order by sales_amount desc
limit 10;

#9. revenue contribution in %
select
p.category,
sum(o.sales_amount)as revenue,
round(sum(o.sales_amount)*100/(select sum(sales_amount) from orders),2)
as revenue_percentage
from orders o
join products p
on o.product_id = p.product_id
group by p.category;