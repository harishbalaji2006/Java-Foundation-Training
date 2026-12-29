delimiter $$
drop procedure if exists sp_lapse_policies_cursor$$
create procedure sp_lapse_policies_cursor(inout p_processed int)
begin
 declare v_done boolean default false;
 declare v_id int;
 declare v_premium decimal(12,2);
 declare v_date date;
 declare cur cursor for
  select policy_id,premium_amount,renewal_date from policies
  where status='active' and renewal_date<curdate()
  order by policy_id for update;
 declare continue handler for not found set v_done=true;
 declare exit handler for sqlexception
 begin
  rollback;
  resignal;
 end;
 start transaction;
 set p_processed=coalesce(p_processed,0);
 open cur;
 read_loop: loop
  fetch cur into v_id,v_premium,v_date;
  if v_done then leave read_loop; end if;
  update policies set status='lapsed' where policy_id=v_id;
  insert into policy_audit(policy_id,action_name,old_status,new_status,
    old_premium,new_premium,old_renewal_date,new_renewal_date)
  values(v_id,'lapse','active','lapsed',v_premium,v_premium,v_date,v_date);
  set p_processed=p_processed+1;
 end loop;
 close cur;
 commit;
end$$
-- set-based alternative: capture and lock eligible rows once, then update and audit in bulk.
drop procedure if exists sp_lapse_policies_set$$
create procedure sp_lapse_policies_set(inout p_processed int)
begin
 declare v_count int default 0;
 declare exit handler for sqlexception
 begin
  rollback;
  drop temporary table if exists tmp_lapse;
  resignal;
 end;
 drop temporary table if exists tmp_lapse;
 create temporary table tmp_lapse (
  policy_id int primary key, premium_amount decimal(12,2), renewal_date date
 ) engine=innodb;
 start transaction;
 insert into tmp_lapse(policy_id,premium_amount,renewal_date)
 select policy_id,premium_amount,renewal_date from policies
 where status='active' and renewal_date<curdate() for update;
 select count(*) into v_count from tmp_lapse;
 update policies p join tmp_lapse t on t.policy_id=p.policy_id
 set p.status='lapsed';
 insert into policy_audit(policy_id,action_name,old_status,new_status,
   old_premium,new_premium,old_renewal_date,new_renewal_date)
 select policy_id,'lapse','active','lapsed',premium_amount,premium_amount,
        renewal_date,renewal_date from tmp_lapse;
 commit;
 set p_processed=coalesce(p_processed,0)+v_count;
 drop temporary table tmp_lapse;
end$$
delimiter ;
