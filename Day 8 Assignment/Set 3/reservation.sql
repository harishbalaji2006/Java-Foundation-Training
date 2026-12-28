-- Task 1: Place an order as one atomic transaction.

delimiter $$
create procedure place_order(
    in p_customer_name varchar(100),
    in p_product_id int,
    in p_quantity int
)
begin
    declare v_stock int;
    declare v_price decimal(10,2);
    declare v_product_found int default 1;
    declare v_order_id int;

    declare continue handler for not found
        set v_product_found = 0;

    declare exit handler for sqlexception
    begin
        rollback;
        resignal;
    end;

    if p_customer_name is null or trim(p_customer_name) = '' then
        signal sqlstate '45000'
            set message_text = 'Customer name is required';
    end if;

    if p_quantity is null or p_quantity <= 0 then
        signal sqlstate '45000'
            set message_text = 'Quantity must be greater than zero';
    end if;

    start transaction;

    set v_product_found = 1;

    select stock, unit_price
    into v_stock, v_price
    from product
    where product_id = p_product_id
    for update;

    if v_product_found = 0 then
        signal sqlstate '45000'
            set message_text = 'Product does not exist';
    end if;

    if v_stock < p_quantity then
        signal sqlstate '45000'
            set message_text = 'Insufficient stock. Order cancelled';
    end if;

    update product
    set stock = stock - p_quantity
    where product_id = p_product_id;

    insert into orders
    (customer_name, order_status, payment_status)
    values
    (p_customer_name, 'reserved', 'pending');

    set v_order_id = last_insert_id();

    insert into order_item
    (order_id, product_id, quantity, unit_price)
    values
    (v_order_id, p_product_id, p_quantity, v_price);

    commit;

    select v_order_id as order_id,
           'Stock reserved and order created successfully' as result;
end $$

delimiter ;

call place_order('Arun Kumar', 101, 2);
+----------+-----------------------------------------------+
| order_id | result                                        |
+----------+-----------------------------------------------+
|        1 | Stock reserved and order created successfully |
+----------+-----------------------------------------------+
select product_id, product_name, stock
from product
where product_id = 101;
+------------+----------------+-------+
| product_id | product_name   | stock |
+------------+----------------+-------+
|        101 | Wireless Mouse |    18 |
+------------+----------------+-------+
select o.order_id, o.customer_name, oi.product_id,
       oi.quantity, oi.unit_price
from orders o
join order_item oi on o.order_id = oi.order_id;
+----------+---------------+------------+----------+------------+
| order_id | customer_name | product_id | quantity | unit_price |
+----------+---------------+------------+----------+------------+
|        1 | Arun Kumar    |        101 |        2 |     650.00 |
+----------+---------------+------------+----------+------------+
-- Task 1: Demonstrate rollback when stock is insufficient.

select product_id, product_name, stock as stock_before_failure
from product
where product_id = 104;
+------------+--------------+----------------------+
| product_id | product_name | stock_before_failure |
+------------+--------------+----------------------+
|        104 | USB Cable    |                    5 |
+------------+--------------+----------------------+
select product_id, product_name, stock as stock_after_failure
from product
where product_id = 104;

select *
from orders
where customer_name = 'Bala Kumar';
+------------+--------------+---------------------+
| product_id | product_name | stock_after_failure |
+------------+--------------+---------------------+
|        104 | USB Cable    |                   5 |
+------------+--------------+---------------------+
call place_order('Charan', 102, 1);
+----------+-----------------------------------------------+
| order_id | result                                        |
+----------+-----------------------------------------------+
|        2 | Stock reserved and order created successfully |
+----------+-----------------------------------------------+
set @failed_order_id = (
    select max(order_id)
    from orders
    where customer_name = 'Charan'
);

start transaction;

update product p
join order_item oi on p.product_id = oi.product_id
set p.stock = p.stock + oi.quantity
where oi.order_id = @failed_order_id;

update orders
set order_status = 'cancelled',
    payment_status = 'failed'
where order_id = @failed_order_id;

commit;

select p.product_id, p.product_name, p.stock
from product p
where p.product_id = 102;
+------------+--------------+-------+
| product_id | product_name | stock |
+------------+--------------+-------+
|        102 | Keyboard     |    15 |
+------------+--------------+-------+
select order_id, customer_name, order_status, payment_status
from orders
where order_id = @failed_order_id;
+----------+---------------+--------------+----------------+
| order_id | customer_name | order_status | payment_status |
+----------+---------------+--------------+----------------+
|        2 | Charan        | cancelled    | failed         |
+----------+---------------+--------------+----------------+

select product_id, product_name, stock
from product
order by product_id;
+------------+-----------------+-------+
| product_id | product_name    | stock |
+------------+-----------------+-------+
|        101 | Wireless Mouse  |    18 |
|        102 | Keyboard        |    15 |
|        103 | Headphones      |     8 |
|        104 | USB Cable       |     5 |
|        201 | T-Shirt         |    30 |
|        202 | Jeans           |    12 |
|        203 | Jacket          |     6 |
|        204 | Cap             |    18 |
|        301 | Mixer Grinder   |    10 |
|        302 | Electric Kettle |     7 |
|        303 | Toaster         |     4 |
+------------+-----------------+-------+

select * from orders order by order_id;
select * from order_item order by order_item_id;
