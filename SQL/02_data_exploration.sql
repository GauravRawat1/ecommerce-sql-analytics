use ecommerce;
show tables;

#table structure
desc customers;
desc products;
desc orders;

# dataset size
select count(*) as total_customers
from customers;

select count(*) as total_products
from products;

select count(*) as total_orders
from orders;

#sample data
select *
from customers
limit 10;

select *
from products
limit 10;

select *
from orders
limit 10;

#checking for missing values

#Customers
select
count(*) as total_rows,
count(customer_id) as id_available,
count(customer_name) as name_available,
count(city) as city_available
from customers;

#products
select
count(*) as total_rows,
count(product_id) as id_available,
count(product_name) as name_available,
count(category) as category_available,
count(price)
from products;

#orders
select
count(*) as total_orders,
count(order_id),
count(customer_id),
count(product_id),
count(sales_amount)
from orders;

#checking duplicate records

#customers
select
customer_id,
count(*) as duplicate_count
from customers
group by customer_id
having count(*) > 1;

#products
select
product_id,
count(*) as duplicate_count
from products
group by product_id
having count(*) > 1;

#orders
select
order_id,
count(*) as duplicate_count
from orders
group by order_id
having count(*) > 1;

#check data range
select
min(order_date) as first_order,
max(order_date) as latest_order
from orders;

#category distribution
select
category,
count(*) as total_products
from products
group by category
order by total_products desc;

#basic revenue overview
select
sum(sales_amount) as total_revenue,
avg(sales_amount) as average_order_value,
min(sales_amount) as minimum_sale,
max(sales_amount) as highest_sale
from orders;