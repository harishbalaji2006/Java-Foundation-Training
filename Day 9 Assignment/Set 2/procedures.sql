delimiter $$
create function fn_premium_with_no_claim_discount(
 p_base decimal(12,2), p_years int
) returns decimal(12,2)
deterministic no sql
begin
 return round(p_base*(1-least(greatest(p_years,0),5)*0.05),2);
end$$

create procedure sp_renew_policy(in p_policy_id int)
begin
 declare v_status varchar(20) default null;
 declare v_base decimal(12,2);
 declare v_old decimal(12,2);
 declare v_new decimal(12,2);
 declare v_years int;
 declare v_date date;
 declare v_next date;
 declare v_pending int default 0;
 declare v_missing boolean default false;
 declare exit handler for sqlexception
 begin
  rollback;
  resignal;
 end;
 start transaction;
 begin
  declare continue handler for not found set v_missing=true;
  select status,base_premium,premium_amount,no_claim_years,renewal_date
  into v_status,v_base,v_old,v_years,v_date
  from policies where policy_id=p_policy_id for update;
 end;
 if v_missing then
  signal sqlstate '45000' set message_text='policy not found';
 end if;
 if v_status<>'active' then
  signal sqlstate '45000' set message_text='policy is not active';
 end if;
 select count(*) into v_pending from claims
 where policy_id=p_policy_id and claim_status='pending';
 if v_pending>0 then
  signal sqlstate '45000' set message_text='pending claim prevents renewal';
 end if;
 set v_new=fn_premium_with_no_claim_discount(v_base,v_years);
 set v_next=date_add(greatest(v_date,curdate()),interval 1 month);
 update policies set premium_amount=v_new,renewal_date=v_next
 where policy_id=p_policy_id;
 insert into policy_audit(policy_id,action_name,old_status,new_status,
 old_premium,new_premium,old_renewal_date,new_renewal_date)
 values(p_policy_id,'renew','active','active',v_old,v_new,v_date,v_next);
 commit;
end$$
delimiter ;
