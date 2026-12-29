use telecom;

create or replace view vw_prepaid_subscribers as
select subscriber_id, customer_name, plan_id, balance, expiry_date
from subscribers
where account_type = 'prepaid';

create or replace view vw_recharge_summary as
select s.subscriber_id, s.customer_name,
       count(r.recharge_id) as recharge_count,
       coalesce(sum(r.amount), 0) as total_recharge,
       max(r.recharge_date) as last_recharge
from subscribers s
left join recharge_history r on s.subscriber_id = r.subscriber_id
where s.account_type = 'prepaid'
group by s.subscriber_id, s.customer_name;
