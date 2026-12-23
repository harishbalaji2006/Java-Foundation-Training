-- task 1
-- 1: total call minutes per plan
select
    p.plan_name,
    sum(c.call_minutes) as total_call_minutes
from plans p
join subscribers s on s.plan_id = p.plan_id
join call_records c on c.subscriber_id = s.subscriber_id
group by p.plan_id, p.plan_name
order by total_call_minutes desc;
+-----------+--------------------+
| plan_name | total_call_minutes |
+-----------+--------------------+
| smart     |                240 |
| premium   |                215 |
| family    |                150 |
| basic     |                100 |
+-----------+--------------------+
--   2: subscribers whose monthly data usage exceeds their plan limit
select
    s.subscriber_id,
    s.subscriber_name,
    p.plan_name,
    date_format(c.call_date, '%y-%m') as usage_month,
    round(sum(c.data_used_mb) / 1024, 2) as data_used_gb,
    p.data_limit_gb
from subscribers s
join plans p on p.plan_id = s.plan_id
join call_records c on c.subscriber_id = s.subscriber_id
group by s.subscriber_id, s.subscriber_name, p.plan_name,
         date_format(c.call_date, '%y-%m'), p.data_limit_gb
having sum(c.data_used_mb) > p.data_limit_gb * 1024
order by usage_month, data_used_gb desc;
+---------------+-----------------+-----------+-------------+--------------+---------------+
| subscriber_id | subscriber_name | plan_name | usage_month | data_used_gb | data_limit_gb |
+---------------+-----------------+-----------+-------------+--------------+---------------+
|           106 | farah           | family    | 26-12       |        34.18 |            30 |
|           107 | gokul           | premium   | 26-12       |        21.48 |            20 |
|           102 | bala            | smart     | 26-12       |        11.72 |            10 |
|           104 | divya           | smart     | 26-12       |        11.72 |            10 |
+---------------+-----------------+-----------+-------------+--------------+---------------+
--   3: month-wise invoice revenue
select
    date_format(invoice_date, '%Y-%m') as revenue_month,
    sum(amount) as total_revenue
from invoices
group by date_format(invoice_date, '%Y-%m')
order by revenue_month;
+---------------+---------------+
| revenue_month | total_revenue |
+---------------+---------------+
| 2026-11       |       1197.00 |
| 2026-12       |       3393.00 |
+---------------+---------------+
--   4: unpaid invoices overdue by more than 15 days
select
    invoice_id,
    subscriber_id,
    amount,
    due_date,
    datediff(current_date, due_date) as days_overdue
from invoices
where payment_status = 'unpaid'
  and due_date < date_sub(current_date, interval 15 day)
order by due_date;
+------------+---------------+--------+------------+--------------+
| invoice_id | subscriber_id | amount | due_date   | days_overdue |
+------------+---------------+--------+------------+--------------+
|       1001 |           101 | 199.00 | 2026-11-15 |           38 |
|       1003 |           103 | 599.00 | 2026-11-17 |           36 |
+------------+---------------+--------+------------+--------------+
--   5: subscribers with no usage records
select
    s.subscriber_id,
    s.subscriber_name,
    s.circle
from subscribers s
left join call_records c on c.subscriber_id = s.subscriber_id
where c.record_id is null
order by s.subscriber_id;
+---------------+-----------------+---------+
| subscriber_id | subscriber_name | circle  |
+---------------+-----------------+---------+
|           109 | inba            | chennai |
|           110 | jaya            | madurai |
+---------------+-----------------+---------+
--   6: average revenue per user (arpu) by circle
select
    s.circle,
    count(distinct s.subscriber_id) as subscriber_count,
    coalesce(sum(i.amount), 0) as total_revenue,
    round(coalesce(sum(i.amount), 0) / count(distinct s.subscriber_id), 2) as arpu
from subscribers s
left join invoices i on i.subscriber_id = s.subscriber_id
group by s.circle
order by arpu desc;
+------------+------------------+---------------+--------+
| circle     | subscriber_count | total_revenue | arpu   |
+------------+------------------+---------------+--------+
| coimbatore |                2 |       1198.00 | 599.00 |
| trichy     |                2 |       1198.00 | 599.00 |
| chennai    |                3 |       1397.00 | 465.67 |
| madurai    |                3 |        797.00 | 265.67 |
+------------+------------------+---------------+--------+
--   7: plan popularity by number of subscribers
select
    p.plan_name,
    count(s.subscriber_id) as subscriber_count
from plans p
left join subscribers s on s.plan_id = p.plan_id
group by p.plan_id, p.plan_name
order by subscriber_count desc, p.plan_name;
+-----------+------------------+
| plan_name | subscriber_count |
+-----------+------------------+
| basic     |                3 |
| smart     |                3 |
| family    |                2 |
| premium   |                2 |
+-----------+------------------
--   8: top ten data consumers
select
    s.subscriber_id,
    s.subscriber_name,
    round(sum(c.data_used_mb) / 1024, 2) as total_data_used_gb
from subscribers s
join call_records c on c.subscriber_id = s.subscriber_id
group by s.subscriber_id, s.subscriber_name
order by total_data_used_gb desc
limit 10;
+---------------+-----------------+--------------------+
| subscriber_id | subscriber_name | total_data_used_gb |
+---------------+-----------------+--------------------+
|           106 | farah           |              34.18 |
|           107 | gokul           |              21.48 |
|           102 | bala            |              15.14 |
|           104 | divya           |              11.72 |
|           103 | charan          |               8.79 |
|           108 | hema            |               2.44 |
|           101 | arun            |               2.05 |
|           105 | eshwar          |               0.68 |
+---------------+-----------------+--------------------+
-- task 2: 
  --1: format invoice numbers using concat, lpad and year
select
    invoice_id,
    concat('inv-', year(invoice_date), '-', lpad(invoice_id, 5, '0')) as formatted_invoice_number
from invoices
order by invoice_id;
+------------+--------------------------+
| invoice_id | formatted_invoice_number |
+------------+--------------------------+
|       1001 | inv-2026-01001           |
|       1002 | inv-2026-01002           |
|       1003 | inv-2026-01003           |
|       1004 | inv-2026-01004           |
|       1005 | inv-2026-01005           |
|       1006 | inv-2026-01006           |
|       1007 | inv-2026-01007           |
|       1008 | inv-2026-01008           |
|       1009 | inv-2026-01009           |
|       1010 | inv-2026-01010           |
+------------+--------------------------+
  --2: calculate due-date status using date functions
select
    invoice_id,
    due_date,
    payment_status,
    datediff(due_date, current_date) as days_until_due,
    case
        when payment_status = 'paid' then 'paid'
        when due_date < current_date then 'overdue'
        when due_date = current_date then 'due today'
        else 'not yet due'
    end as due_date_status
from invoices
order by due_date;
+------------+------------+----------------+----------------+-----------------+
| invoice_id | due_date   | payment_status | days_until_due | due_date_status |
+------------+------------+----------------+----------------+-----------------+
|       1001 | 2026-11-15 | unpaid         |            -38 | overdue         |
|       1002 | 2026-11-16 | paid           |            -37 | paid            |
|       1003 | 2026-11-17 | unpaid         |            -36 | overdue         |
|       1004 | 2026-12-15 | unpaid         |             -8 | overdue         |
|       1005 | 2026-12-16 | paid           |             -7 | paid            |
|       1006 | 2026-12-17 | unpaid         |             -6 | overdue         |
|       1007 | 2026-12-18 | paid           |             -5 | paid            |
|       1008 | 2026-12-19 | unpaid         |             -4 | overdue         |
|       1009 | 2026-12-20 | paid           |             -3 | paid            |
|       1010 | 2026-12-21 | unpaid         |             -2 | overdue         |
+------------+------------+----------------+----------------+-----------------+
--3: sum and avg ignore null values
select
    s.subscriber_id,
    s.subscriber_name,
    sum(c.data_used_mb) as total_data_mb,
    avg(c.data_used_mb) as average_record_data_mb
from subscribers s
left join call_records c on c.subscriber_id = s.subscriber_id
group by s.subscriber_id, s.subscriber_name
order by s.subscriber_id;
+---------------+-----------------+---------------+------------------------+
| subscriber_id | subscriber_name | total_data_mb | average_record_data_mb |
+---------------+-----------------+---------------+------------------------+
|           101 | arun            |       2100.00 |            1050.000000 |
|           102 | bala            |      15500.00 |            7750.000000 |
|           103 | charan          |       9000.00 |            9000.000000 |
|           104 | divya           |      12000.00 |           12000.000000 |
|           105 | eshwar          |        700.00 |             700.000000 |
|           106 | farah           |      35000.00 |           35000.000000 |
|           107 | gokul           |      22000.00 |           22000.000000 |
|           108 | hema            |       2500.00 |            2500.000000 |
|           109 | inba            |          NULL |                   NULL |
|           110 | jaya            |          NULL |                   NULL |
+---------------+-----------------+---------------+------------------------+

-- task 4: revenue per plan and circle using join, group by and sum
select
    p.plan_name,
    s.circle,
    count(distinct s.subscriber_id) as subscriber_count,
    coalesce(sum(i.amount), 0) as total_revenue
from plans p
join subscribers s on s.plan_id = p.plan_id
left join invoices i on i.subscriber_id = s.subscriber_id
group by p.plan_id, p.plan_name, s.circle
order by p.plan_name, s.circle;
+-----------+------------+------------------+---------------+
| plan_name | circle     | subscriber_count | total_revenue |
+-----------+------------+------------------+---------------+
| basic     | chennai    |                1 |        199.00 |
| basic     | madurai    |                2 |        398.00 |
| family    | chennai    |                1 |        799.00 |
| family    | trichy     |                1 |        799.00 |
| premium   | coimbatore |                2 |       1198.00 |
| smart     | chennai    |                1 |        399.00 |
| smart     | madurai    |                1 |        399.00 |
| smart     | trichy     |                1 |        399.00 |
+-----------+------------+------------------+---------------+
