delimiter $$

create procedure sp_recharge(
    in p_id int,
    in p_plan int,
    in p_amount decimal(10,2),
    out p_balance decimal(10,2)
)
begin
    declare v_price decimal(10,2) default null;
    declare v_days int;
    declare v_balance decimal(10,2) default null;
    declare v_expiry date;
    declare exit handler for sqlexception
    begin
        rollback;
        resignal;
    end;
    set p_balance = null;
    start transaction;
    if p_amount is null or p_amount <= 0 then
        signal sqlstate '45000' set message_text = 'invalid amount';
    end if;
    select balance, expiry_date into v_balance, v_expiry
    from subscribers
    where subscriber_id = p_id and account_type = 'prepaid'
    for update;
    if v_balance is null then
        signal sqlstate '45000' set message_text = 'invalid subscriber';
    end if;
    select price, validity_days into v_price, v_days
    from plans where plan_id = p_plan
    for share;
    if v_price is null or v_days <= 0 or p_amount <> v_price then
        signal sqlstate '45000' set message_text = 'invalid plan or amount';
    end if;
    set p_balance = v_balance + p_amount;
    update subscribers
    set balance = p_balance, plan_id = p_plan,
        expiry_date = date_add(greatest(coalesce(v_expiry, curdate()), curdate()), interval v_days day)
    where subscriber_id = p_id;
    insert into recharge_history(subscriber_id, plan_id, amount)
    values(p_id, p_plan, p_amount);
    commit;
end $$

create function fn_validity_days_left(p_expiry date)
returns int
no sql
begin
    return greatest(datediff(p_expiry, curdate()), 0);
end $$

delimiter ;
