-- query 1: products with a return rate above 10 percent.
select p.product_id, p.product_name,
       ifnull(sum(r.quantity), 0) as returned_qty,
       ifnull(sum(s.quantity), 0) as sold_qty,
       round(100.0 * ifnull(sum(r.quantity), 0) / sum(s.quantity), 2) as return_rate
from products p
join sales s on s.product_id = p.product_id
left join returns r on r.product_id = p.product_id
group by p.product_id, p.product_name
having return_rate > 10;
+------------+--------------+--------------+----------+-------------+
| product_id | product_name | returned_qty | sold_qty | return_rate |
+------------+--------------+--------------+----------+-------------+
|          1 | laptop       |           12 |       70 |       17.14 |
+------------+--------------+--------------+----------+-------------+
-- query 2: customers who have returns but no paid or pending refund.
select distinct c.customer_id, c.customer_name
from customers c
join returns r on r.customer_id = c.customer_id
where not exists (
    select 1
    from refunds f
    where f.return_id = r.return_id
      and f.status in ('paid', 'pending')
);
+-------------+---------------+
| customer_id | customer_name |
+-------------+---------------+
|           3 | chitra        |
+-------------+---------------+
-- query 3: store(s) with the highest total paid refund value.
select st.store_id, st.store_name, sum(f.refund_amount) as total_refund
from stores st
join returns r on r.store_id = st.store_id
join refunds f on f.return_id = r.return_id
where f.status = 'paid'
group by st.store_id, st.store_name
having total_refund >= all (
    select sum(f2.refund_amount)
    from returns r2
    join refunds f2 on f2.return_id = r2.return_id
    where f2.status = 'paid'
    group by r2.store_id
);
+----------+-----------------+--------------+
| store_id | store_name      | total_refund |
+----------+-----------------+--------------+
|        1 | madurai central |      1050.00 |
+----------+-----------------+--------------+
-- query 4: employees and their managers (self join).
select e.employee_name as employee,
       m.employee_name as manager
from employees e
left join employees m on e.manager_id = m.employee_id
order by e.employee_id;
+----------+---------+
| employee | manager |
+----------+---------+
| meena    | NULL    |
| raja     | meena   |
| kavi     | meena   |
| suresh   | NULL    |
| nila     | suresh  |
+----------+---------+
-- query 5: total paid and pending refund value by store.
select st.store_name,
       sum(case when f.status = 'paid' then f.refund_amount else 0 end) as paid_refund,
       sum(case when f.status = 'pending' then f.refund_amount else 0 end) as pending_refund
from stores st
left join returns r on r.store_id = st.store_id
left join refunds f on f.return_id = r.return_id
group by st.store_id, st.store_name
order by st.store_id;
+-----------------+-------------+----------------+
| store_name      | paid_refund | pending_refund |
+-----------------+-------------+----------------+
| madurai central |     1050.00 |           0.00 |
| chennai city    |      600.00 |           0.00 |
| coimbatore mall |      400.00 |         100.00 |
| mumbai central  |        0.00 |           0.00 |
+-----------------+-------------+----------------+
-- query 6: number of returned units by return reason.
select reason, sum(quantity) as returned_units
from returns
group by reason
order by returned_units desc;
+--------------+----------------+
| reason       | returned_units |
+--------------+----------------+
| defective    |             12 |
| changed mind |             10 |
| damaged      |              8 |
| wrong item   |              3 |
+--------------+----------------+
-- query 7: monthly return count and returned quantity.
select date_format(return_date, '%y-%m') as return_month,
       count(*) as return_count,
       sum(quantity) as returned_units
from returns
group by return_month
order by return_month;
+--------------+--------------+----------------+
| return_month | return_count | returned_units |
+--------------+--------------+----------------+
| 2026-02      |            7 |             33 |
+--------------+--------------+----------------+
-- query 8: demonstrate the not in null pitfall.
select r.return_id
from returns r
where not exists (
    select 1
    from refunds f
    where f.return_id = r.return_id
);
+-----------+
| return_id |
+-----------+
|         4 |
|         7 |
+-----------+
-- query 9: stores with paid refund total greater than any other store in the same region.
with store_totals as (
    select st.store_id, st.store_name, st.region,
           ifnull(sum(f.refund_amount), 0) as total_refund
    from stores st
    left join returns r on r.store_id = st.store_id
    left join refunds f on f.return_id = r.return_id and f.status = 'paid'
    group by st.store_id, st.store_name, st.region
)
select *
from store_totals a
where total_refund > any (
    select total_refund
    from store_totals b
    where b.region = a.region and b.store_id <> a.store_id
);
+----------+-----------------+--------+--------------+
| store_id | store_name      | region | total_refund |
+----------+-----------------+--------+--------------+
|        1 | madurai central | south  |      1050.00 |
|        3 | coimbatore mall | west   |       400.00 |
+----------+-----------------+--------+--------------+
-- query 10: stores with paid refund total greater than all other stores in the same region.
with store_totals as (
    select st.store_id, st.store_name, st.region,
           ifnull(sum(f.refund_amount), 0) as total_refund
    from stores st
    left join returns r on r.store_id = st.store_id
    left join refunds f on f.return_id = r.return_id and f.status = 'paid'
    group by st.store_id, st.store_name, st.region
)
select *
from store_totals a
where total_refund > all (
    select total_refund
    from store_totals b
    where b.region = a.region and b.store_id <> a.store_id
);
+----------+-----------------+--------+--------------+
| store_id | store_name      | region | total_refund |
+----------+-----------------+--------+--------------+
|        1 | madurai central | south  |      1050.00 |
|        3 | coimbatore mall | west   |       400.00 |
+----------+-----------------+--------+--------------+
