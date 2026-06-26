use ecommerce;

#1. cohort analysis

with customer_first_purchase as(
    select
    customer_id;
    min(order_date) as first_purchase_date
    from orders
    group by customer_id
)
select *
from customer_first_purchase;

with customer_cohort as(
    select
    customer_id,
    date_format(min(order_date),'%Y-%m')
    as cohort_month
    from orders
    group by customer_id
)
select *
from customer_cohort;

with customer_cohort as(
    select
    customer_id,
    date_format(min(order_date),'%Y-%m')
    as cohort_month
    from orders
    group by customer_id
)
select 
cohort_month,
count(customer_id) as customers
from customer_cohort
group by cohort_month;

#2. retention analysis

with customer_activity as
(
    select
    customer_id,
    date_format(order_date,'%Y-%m')
    as order_month
    from orders
    group by
    customer_id,
    order_month
)
select *
from customer_activity;

with first_purchase as(
    select
    customer_id,
    date_format(min(order_date),'%Y-%m')
    as cohort_month
    from orders
    group by customer_id
),
activity as(
    select
    customer_id,
    date_format(order_date,'%Y-%m')
    as active_month
    from orders
    group by
    customer_id,
    active_month
)
select
f.cohort_month,
a.active_month,
count(distinct a.customer_id)
as customers
from first_purchase f
join activity a
on f.customer_id = a.customer_id
group by
f.cohort_month,
a.active_month;

#3. repeat purchase analysis
select
customer_id,
count(order_id)
as total_orders
from orders
group by customer_id
having count(order_id) > 1;

#4. customer lifetime value(CLV)
select
customer_id,
sum(sales_amount)
as lifetime_value
from orders
group by customer_id
order by lifetime_value desc;
