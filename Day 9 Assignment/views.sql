create or replace view vw_policy_due as
select p.policy_id, c.customer_id, c.customer_name,
       p.policy_type, p.premium_amount, p.renewal_date, p.status
from policies p
join customers c on c.customer_id=p.customer_id
where p.status='active'
  and p.renewal_date between curdate() and date_add(curdate(), interval 30 day);
select * from vw_policy_due order by renewal_date,policy_id;
