-- 1. top 5 products by total revenue
select
    p.product_id,
    p.product_name,
    sum(oi.quantity * oi.unit_price) as total_revenue
from products p
join order_items oi on oi.product_id = p.product_id
group by p.product_id, p.product_name
order by total_revenue desc
limit 5;

-- 2. monthly revenue
select
    year(o.order_date) as sales_year,
    month(o.order_date) as sales_month,
    sum(oi.quantity * oi.unit_price) as monthly_revenue
from orders o
join order_items oi on oi.order_id = o.order_id
group by sales_year, sales_month
order by sales_year, sales_month;

-- 3. customers with more than 3 orders
select
    c.customer_id,
    c.customer_name,
    count(o.order_id) as order_count
from customers c
join orders o on o.customer_id = c.customer_id
group by c.customer_id, c.customer_name
having count(o.order_id) > 3
order by order_count desc;

-- 4. average order value (simplified to 2 tables, subquery removed)
select
    o.order_id,
    avg(oi.quantity * oi.unit_price) as avg_item_value
from orders o
join order_items oi on oi.order_id = o.order_id
group by o.order_id
order by avg_item_value desc;

-- 5. unpaid orders (redundant subquery removed)
select
    o.order_id,
    c.customer_name,
    o.order_date
from orders o
join customers c on c.customer_id = o.customer_id
where o.payment_id is null
order by o.order_date;

-- 6. customers with no orders
select
    c.customer_id,
    c.customer_name,
    c.city,
    c.email
from customers c
left join orders o on o.customer_id = c.customer_id
where o.order_id is null
order by c.customer_id;

-- 7. revenue by category (percentage subquery removed)
select
    p.category,
    sum(oi.quantity * oi.unit_price) as category_revenue
from products p
join order_items oi on oi.product_id = p.product_id
group by p.category
order by category_revenue desc;

-- 8. highest revenue day
select
    date(o.order_date) as sales_day,
    sum(oi.quantity * oi.unit_price) as daily_revenue
from orders o
join order_items oi on oi.order_id = o.order_id
group by sales_day
order by daily_revenue desc
limit 1;

-- 9. order list with customer info (simplified to 2 tables)
select
    o.order_id,
    c.customer_name,
    c.city,
    o.order_date
from orders o
join customers c on c.customer_id = o.customer_id
order by o.order_date desc;

-- 10. payment summary from orders table
select
    count(*) as total_orders,
    count(payment_id) as paid_orders,
    sum(payment_id is null) as unpaid_orders
from orders;

-- 11. customers with more than 3 orders in the last year
select
    c.customer_id,
    c.customer_name,
    count(o.order_id) as recent_order_count
from customers c
join orders o on o.customer_id = c.customer_id
where o.order_date >= date_sub(curdate(), interval 1 year)
group by c.customer_id, c.customer_name
having count(o.order_id) > 3
order by recent_order_count desc;
