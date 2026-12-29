delimiter $$

create procedure sp_notify_cursor()
begin
    declare v_done int default 0;
    declare v_id int;
    declare v_count int default 0;
    declare cur cursor for
        select subscriber_id from subscribers
        where account_type = 'prepaid' and balance < 50;
    declare continue handler for not found set v_done = 1;
    open cur;
    read_loop: loop
        fetch cur into v_id;
        if v_done = 1 then
            leave read_loop;
        end if;
        insert into notifications(subscriber_id, message)
        values(v_id, 'low balance. please recharge.');
        set v_count = v_count + 1;
    end loop;
    close cur;
    select v_count as processed;
end $$

create procedure sp_notify_set()
begin
    insert into notifications(subscriber_id, message)
    select subscriber_id, 'low balance. please recharge.'
    from subscribers
    where account_type = 'prepaid' and balance < 50;
    select row_count() as processed;
end $$

delimiter ;
