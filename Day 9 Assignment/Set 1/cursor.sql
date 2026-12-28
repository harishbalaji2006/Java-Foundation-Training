delimiter $$
create procedure sp_create_overdue_followups()
begin
    declare v_done boolean default false;
    declare v_order_id int;

    declare cur_pending cursor for
        select order_id
        from orders
        where status = 'pending'
          and order_date < current_date() - interval 3 day;

    declare continue handler for not found set v_done = true;

    open cur_pending;

    read_loop: loop
        fetch cur_pending into v_order_id;

        if v_done then
            leave read_loop;
        end if;

        insert into order_followups(order_id, followup_date, note)
        values (
            v_order_id,
            current_date(),
            'Order has been pending for more than three days'
        );
    end loop;

    close cur_pending;
end$$
delimiter ;

call sp_create_overdue_followups();

delimiter $$
create procedure sp_check_order_quantity(in p_quantity int)
begin
    if p_quantity is null or p_quantity <= 0 then
        signal sqlstate '45000'
            set message_text = 'order quantity must be greater than zero';
    end if;

    select 'quantity accepted' as result;
end$$
delimiter ;

call sp_check_order_quantity(0);
