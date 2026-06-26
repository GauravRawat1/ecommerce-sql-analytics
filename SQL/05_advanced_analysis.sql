use ecommerce;

#1. Common table epression (CTE)
with customer_spending as(
    select
    customer_id,
    sum(sales_amount) as total_spending
    from orders
    group by customer_id
)
select*
from customer_spending
where total_spending >
(
    select avg(total_spending)
    from customer_spending
);

#2. customer revenue ranking
with customer_sales as
(
    select
    customer_id,
    sum(sales_amount) as revenue
    from orders
    group by customer_id
)
select
customer_id,
revenue,
RANK() over(
    order by revenue desc
    )
as customer_rank
from customer_sales;

#3. top 5 customers
with ranked_customers as(
    select
    customer_id,
    sum(sales_amount) as revenue,
    rank() over(
        order by sum(sales_amount) desc
    ) as rank_no
    from orders
    group by customer_id
)
select*
from ranked_customers
where rank_no <= 5;

#4.Revenue analysis
with monthly_sales as(
    select
    month(order_date) as month,
    sum(sales_amount) as revenue
    from orders
    group by month(order_data)
)
select
month,
revenue,
sum(revenue) over(
    order by month
)
as runinng_revenue
from monthly_sales;

#5. month over month growth
with monthly_sales as(
    select 
    month(order_date ) as month,
    sum(sales_amount) as revenue
    from orders
    group by month(order_data)
)
select
month,
revenue,
LAG(revenue)
over(order by month)
as previous_month_sales
from monthly_sales;

#6. calculate growth %
with monthly_sales as
(
    select
    monthly(order_data) as month,
    sum(sales_amount) as revenue
    from orders
    group by month(order_data)
)
select
month,
revenue,
round(
    (revenue - LAG(revenue)
    over(order by month))
    /
    LAG(revenue)
    over(order by month)
    *100,2
)
as growth_percentage
from monthly_sales;

#7. product performance ranking
with product_sales as(
    select
    p.product_name,
    sum(o.sales_amount) as revenue
    from orders o
    join products p
    on o.product_id = p.product_id
    group by p.product_name
)
select
product_name,
revenue,
rank() over(
    order by revenue desc
)
as product_rank
from product_sales;

#8. top product per category
with product_rank as
(
    select
    p.category,
    p.product_name,
    sum(o.sales_amount) as revenue,
    rank() over(
        partition by p.category
        order by sum(o.sales_amount) desc
    )
    as rank_no
    from orders o
    join products p
    on o.product_id = p.product_id
    group by
    p.category,
    p.product_name
)
select *
from product_rank
where rank_no <= 3;
