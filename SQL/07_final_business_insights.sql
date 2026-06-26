use ecommerce;

#1. Overall Business performance KPI
select
count(order_id) as total_orders,
sum(quantity) as total_items_sold,
round(sum(sales_amount),2) as total_revenue,
round(avg(sales_amount),2) as average_order_value
from orders;

#2. Best performing category
select
p.category,
sum(o.sales_amount) as revenue
from orders o
join products p
on o.product_id = p.product_id
group by p.category
order by revenue desc
limit 1;

#3. Top 5 Product by revenue
select
p.product_name,
SUM(o.sales_amount) AS revenue
FROM orders o
JOIN products p
ON o.product_id=p.product_id
GROUP BY p.product_name
ORDER BY revenue DESC
LIMIT 5;

#4. Top 5 customers
select
c.customer_name,
sum(o.sales_amount) as spending
from orders o
join customers c
on o.customer_id = c.Customer_id
group by c.customer_name
order by spending desc
limit 5;

#5. Monthly sales trend
select 
date_format(order_date,'%Y-%m')
as month,
sum(sales_amount)
as revenue
from orders
group by month
order by month;

#6. Highest sales month
select 
date_format(order_date, '%Y-%m')
as month,
sum(sales_amount)
as revenue
from orders
group by month
order by revenue desc
limit 1;

#7. Customer retention rate
select
round(
    count(
        case
        when orderr_count > 1
        then customer_id
        end
    )
    /
    count(customer_id)
    *100, 2
)
as retention_rate
from(
    select
    customer_id,
    count(order_id) as order_count
    from orders
    group by customer_id
)t;

#8. Revenue contribution by category
select
p.category,
sum(o.sales_amount) as revenue,
round(
    sum(o.sales_amount)*100
    /
    (select dum(sales_amount)
    from orders)
    ,2
)
as contribution_percentage
from orders o
join products p
on o.product_id = p.product_id
group by p.category;

#9. Final Business summary
select
'Total Revenue' as metric,
sum(sales_amount) as value
from orders
union all
select
'Total Orders',
count(order_id)
from orders
union all
select
'Average Order Value',
avg(sales_amount)
from orders;