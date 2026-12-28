delimiter $$

create procedure sp_place_order(
    in p_customer_id int,
    in p_product_id int,
    in p_quantity int,
    out p_order_number int
)
begin
    declare v_stock int;
    declare v_price decimal(10,2);

    declare exit handler for sqlexception
    begin
        rollback;
        resignal;
    end;

    set p_order_number = null;

    if p_quantity is null or p_quantity <= 0 then
        signal sqlstate '45000'
            set message_text = 'quantity must be greater than zero';
    end if;

    start transaction;

    select stock_qty, selling_price
      into v_stock, v_price
    from products
    where product_id = p_product_id
    for update;

    if v_stock < p_quantity then
        signal sqlstate '45000'
            set message_text = 'insufficient stock';
    end if;

    insert into orders(customer_id, order_date, status)
    values (p_customer_id, current_date(), 'pending');

    set p_order_number = last_insert_id();

    insert into order_items(order_id, product_id, quantity, unit_price)
    values (p_order_number, p_product_id, p_quantity, v_price);

    update products
    set stock_qty = stock_qty - p_quantity
    where product_id = p_product_id;

    commit;
end$$

drop function if exists fn_order_total_with_tax$$

create function fn_order_total_with_tax(
    p_order_id int,
    p_tax_rate decimal(5,2)
)
returns decimal(12,2)
deterministic
reads sql data
begin
    declare v_subtotal decimal(12,2);

    select coalesce(sum(quantity * unit_price), 0)
      into v_subtotal
    from order_items
    where order_id = p_order_id;

    return round(v_subtotal * (1 + p_tax_rate / 100), 2);
end$$

delimiter ;

set @new_order_number = null;
call sp_place_order(101, 1, 2, @new_order_number);
select @new_order_number as order_number;

select
    order_id,
    fn_order_total_with_tax(order_id, 8.00) as total_with_tax
from orders;
