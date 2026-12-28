create or replace view vw_order_summary as
select
    o.order_id,
    o.customer_id,
    o.order_date,
    o.status,
    sum(oi.quantity) as total_items,
    sum(oi.quantity * oi.unit_price) as order_value
from orders o
join order_items oi on oi.order_id = o.order_id
group by o.order_id, o.customer_id, o.order_date, o.status;

create or replace view vw_low_stock as
select
    product_id,
    product_name,
    stock_qty,
    reorder_level
from products
where stock_qty <= reorder_level;

create or replace view vw_open_orders as
select order_id, customer_id, order_date, status
from orders
where status = 'pending'
with check option;

update vw_open_orders
set status = 'pending'
where order_id = 1;

