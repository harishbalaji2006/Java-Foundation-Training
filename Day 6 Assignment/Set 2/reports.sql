-- q1. active policies expiring in the next 30 days
select
    p.policy_id,
    p.policy_number,
    c.customer_name,
    p.expiry_date,
    datediff(p.expiry_date, curdate()) as days_to_expiry
from policies p
join customers c on c.customer_id = p.customer_id
where p.policy_status = 'active'
  and p.expiry_date between curdate() and date_add(curdate(), interval 30 day)
order by p.expiry_date;

+-----------+---------------+---------------+-------------+----------------+
| policy_id | policy_number | customer_name | expiry_date | days_to_expiry |
+-----------+---------------+---------------+-------------+----------------+
|       301 | pol-2026-001  | arun kumar    | 2027-01-10  |             18 |
+-----------+---------------+---------------+-------------+----------------+

-- q2. total recorded premium per product
select
    p.product_id,
    sum(pm.premium_amount) as total_premium
from policies p
join premiums pm on pm.policy_id = p.policy_id
group by p.product_id
order by total_premium desc;
+------------+---------------+
| product_id | total_premium |
+------------+---------------+
|        102 |      22000.00 |
|        103 |      18000.00 |
|        104 |      15000.00 |
|        101 |      12500.00 |
|        110 |      11000.00 |
|        106 |       9500.00 |
|        107 |       8500.00 |
|        109 |       4500.00 |
|        105 |       2500.00 |
|        108 |       1200.00 |
+------------+---------------+


-- q3. customers with more than one active policy
select
    c.customer_id,
    c.customer_name,
    count(p.policy_id) as active_policy_count
from customers c
join policies p on p.customer_id = c.customer_id
where p.policy_status = 'active'
group by c.customer_id, c.customer_name
having count(p.policy_id) > 1
order by active_policy_count desc;


-- q4. claim ratio per policy
select
    pm.policy_id,
    sum(cl.claim_amount) as total_claims,
    sum(pm.premium_amount) as total_premium,
    round(100 * sum(cl.claim_amount) / sum(pm.premium_amount), 2) as claim_ratio_percent
from premiums pm
join claims cl on cl.policy_id = pm.policy_id
group by pm.policy_id
order by claim_ratio_percent desc;
+-----------+--------------+---------------+---------------------+
| policy_id | total_claims | total_premium | claim_ratio_percent |
+-----------+--------------+---------------+---------------------+
|       310 |     60000.00 |      11000.00 |              545.45 |
|       307 |     45000.00 |       8500.00 |              529.41 |
|       305 |    100000.00 |      22000.00 |              454.55 |
|       301 |     50000.00 |      12500.00 |              400.00 |
|       304 |     32000.00 |       9500.00 |              336.84 |
|       303 |      8000.00 |       2500.00 |              320.00 |
|       308 |      3500.00 |       1200.00 |              291.67 |
|       309 |     12000.00 |       4500.00 |              266.67 |
|       302 |     25000.00 |      18000.00 |              138.89 |
|       306 |     15000.00 |      15000.00 |              100.00 |
+-----------+--------------+---------------+---------------------+
-- q5. policies without claims
select
    p.policy_id,
    p.policy_number,
    p.customer_id,
    p.product_id,
    p.policy_status
from policies p
left join claims cl on cl.policy_id = p.policy_id
where cl.claim_id is null
order by p.policy_id;

-- q6. customer age bands (using dob column)
select
    customer_id,
    customer_name,
    timestampdiff(year, dob, curdate()) as age,
    case
        when timestampdiff(year, dob, curdate()) between 18 and 30 then '18-30'
        when timestampdiff(year, dob, curdate()) between 31 and 45 then '31-45'
        when timestampdiff(year, dob, curdate()) between 46 and 60 then '46-60'
        else '61+'
    end as age_band
from customers
order by age;
+-------------+-------------------+------+----------+
| customer_id | customer_name     | age  | age_band |
+-------------+-------------------+------+----------+
|           9 | ramesh krishnan   |   30 | 18-30    |
|           3 | karthik raja      |   31 | 31-45    |
|           6 | meena kumari      |   33 | 31-45    |
|           4 | divya bharathi    |   34 | 31-45    |
|           7 | vijay anand       |   35 | 31-45    |
|           1 | arun kumar        |   36 | 31-45    |
|          10 | lakshmi narayanan |   37 | 31-45    |
|           2 | priya sharma      |   38 | 31-45    |
|           8 | anitha devi       |   39 | 31-45    |
|           5 | suresh babu       |   41 | 31-45    |
+-------------+-------------------+------+----------+
-- q7. monthly new policies by policy start date
select
    date_format(start_date, '%Y-%m') as policy_month,
    count(*) as new_policy_count
from policies
group by policy_month
order by policy_month;
+--------------+------------------+
| policy_month | new_policy_count |
+--------------+------------------+
| 2025-03      |                1 |
| 2025-06      |                1 |
| 2026-01      |                1 |
| 2026-02      |                1 |
| 2026-04      |                1 |
| 2026-05      |                1 |
| 2026-07      |                1 |
| 2026-08      |                1 |
| 2026-09      |                1 |
| 2026-10      |                1 |
+--------------+------------------+
-- q8. top five agents by total recorded premium
select
    p.agent_id,
    sum(pm.premium_amount) as total_premium
from policies p
join premiums pm on pm.policy_id = p.policy_id
group by p.agent_id
order by total_premium desc
limit 5;
+----------+---------------+
| agent_id | total_premium |
+----------+---------------+
|      205 |      22000.00 |
|      202 |      18000.00 |
|      206 |      15000.00 |
|      201 |      12500.00 |
|      210 |      11000.00 |
+----------+---------------+

 --task 2 : Use DATE_ADD, DATEDIFF, CASE, CONCAT and SUBSTRING to build age bands and masked policy numbers. 
select
    c.customer_name,
    concat('****', substring(p.policy_number, -4)) as masked_policy_number,
    datediff(p.expiry_date, curdate()) as days_to_expiry,
    case
        when timestampdiff(year, c.dob, curdate()) between 18 and 30 then '18-30'
        when timestampdiff(year, c.dob, curdate()) between 31 and 45 then '31-45'
        when timestampdiff(year, c.dob, curdate()) between 46 and 60 then '46-60'
        else '61+'
    end as age_band,
    case
        when p.expiry_date <= date_add(curdate(), interval 30 day) then 'expiring soon'
        else 'safe'
    end as renewal_flag
from policies p
inner join customers c on c.customer_id = p.customer_id
where p.policy_status = 'active';
  +-------------------+-----------+----------------+----------+---------------+
| customer_name     | protected | days_to_expiry | age_band | renewal_flag  |
+-------------------+-----------+----------------+----------+---------------+
| arun kumar        | ****-001  |             18 | 31-45    | expiring soon |
| priya sharma      | ****-002  |             54 | 31-45    | safe          |
| divya bharathi    | ****-004  |            118 | 31-45    | safe          |
| suresh babu       | ****-005  |            133 | 31-45    | safe          |
| vijay anand       | ****-007  |            197 | 31-45    | safe          |
| ramesh krishnan   | ****-009  |            276 | 18-30    | safe          |
| lakshmi narayanan | ****-010  |            311 | 31-45    | safe          |
+-------------------+-----------+----------------+----------+---------------+
-- task 3: policies with claim ratio strictly above 60 percent
select
    pm.policy_id,
    sum(cl.claim_amount) as total_claims,
    sum(pm.premium_amount) as total_premium,
    round(100 * sum(cl.claim_amount) / sum(pm.premium_amount), 2) as claim_ratio_percent
from premiums pm
join claims cl on cl.policy_id = pm.policy_id
group by pm.policy_id
having claim_ratio_percent > 60
order by claim_ratio_percent desc;
+-----------+--------------+---------------+---------------------+
| policy_id | total_claims | total_premium | claim_ratio_percent |
+-----------+--------------+---------------+---------------------+
|       310 |     60000.00 |      11000.00 |              545.45 |
|       307 |     45000.00 |       8500.00 |              529.41 |
|       305 |    100000.00 |      22000.00 |              454.55 |
|       301 |     50000.00 |      12500.00 |              400.00 |
|       304 |     32000.00 |       9500.00 |              336.84 |
|       303 |      8000.00 |       2500.00 |              320.00 |
|       308 |      3500.00 |       1200.00 |              291.67 |
|       309 |     12000.00 |       4500.00 |              266.67 |
|       302 |     25000.00 |      18000.00 |              138.89 |
|       306 |     15000.00 |      15000.00 |              100.00 |
+-----------+--------------+---------------+---------------------+

--task 4: Use INNER, LEFT and CROSS joins appropriately and explain the choice for each query

-- inner join: policies that have recorded premiums
select
    p.policy_id,
    p.policy_number,
    pm.premium_amount,
    pm.payment_status
from policies p
inner join premiums pm on pm.policy_id = p.policy_id;
+-----------+---------------+----------------+----------------+
| policy_id | policy_number | premium_amount | payment_status |
+-----------+---------------+----------------+----------------+
|       301 | pol-2026-001  |       12500.00 | paid           |
|       302 | pol-2026-002  |       18000.00 | paid           |
|       303 | pol-2026-003  |        2500.00 | paid           |
|       304 | pol-2026-004  |        9500.00 | paid           |
|       305 | pol-2026-005  |       22000.00 | pending        |
|       306 | pol-2026-006  |       15000.00 | unpaid         |
|       307 | pol-2026-007  |        8500.00 | paid           |
|       308 | pol-2026-008  |        1200.00 | paid           |
|       309 | pol-2026-009  |        4500.00 | paid           |
|       310 | pol-2026-010  |       11000.00 | pending        |
+-----------+---------------+----------------+----------------+

-- left join: all policies, including those with no claims
select
    p.policy_id,
    p.policy_number,
    cl.claim_id,
    cl.claim_amount
from policies p
left join claims cl on cl.policy_id = p.policy_id
where cl.claim_id is null;

-- cross join: pair every customer with every product type
select
    c.customer_name,
    pr.product_name,
    pr.product_type
from customers c
cross join products pr
order by c.customer_id, pr.product_id;
+-------------------+----------------------------+--------------+
| customer_name     | product_name               | product_type |
+-------------------+----------------------------+--------------+
| arun kumar        | term life shield           | life         |
| arun kumar        | whole life secure          | life         |
| arun kumar        | family health plus         | health       |
| arun kumar        | senior citizen care        | health       |
| arun kumar        | two wheeler protect        | motor        |
| arun kumar        | comprehensive car cover    | motor        |
| arun kumar        | home fire and theft        | property     |
| arun kumar        | domestic travel safe       | travel       |
| arun kumar        | international travel guard | travel       |
| arun kumar        | critical illness cover     | health       |
| priya sharma      | term life shield           | life         |
| priya sharma      | whole life secure          | life         |
| priya sharma      | family health plus         | health       |
| priya sharma      | senior citizen care        | health       |
| priya sharma      | two wheeler protect        | motor        |
| priya sharma      | comprehensive car cover    | motor        |
| priya sharma      | home fire and theft        | property     |
| priya sharma      | domestic travel safe       | travel       |
| priya sharma      | international travel guard | travel       |
| priya sharma      | critical illness cover     | health       |
| karthik raja      | term life shield           | life         |
| karthik raja      | whole life secure          | life         |
| karthik raja      | family health plus         | health       |
| karthik raja      | senior citizen care        | health       |
| karthik raja      | two wheeler protect        | motor        |
| karthik raja      | comprehensive car cover    | motor        |
| karthik raja      | home fire and theft        | property     |
| karthik raja      | domestic travel safe       | travel       |
| karthik raja      | international travel guard | travel       |
| karthik raja      | critical illness cover     | health       |
| divya bharathi    | term life shield           | life         |
| divya bharathi    | whole life secure          | life         |
| divya bharathi    | family health plus         | health       |
| divya bharathi    | senior citizen care        | health       |
| divya bharathi    | two wheeler protect        | motor        |
| divya bharathi    | comprehensive car cover    | motor        |
| divya bharathi    | home fire and theft        | property     |
| divya bharathi    | domestic travel safe       | travel       |
| divya bharathi    | international travel guard | travel       |
| divya bharathi    | critical illness cover     | health       |
| suresh babu       | term life shield           | life         |
| suresh babu       | whole life secure          | life         |
| suresh babu       | family health plus         | health       |
| suresh babu       | senior citizen care        | health       |
| suresh babu       | two wheeler protect        | motor        |
| suresh babu       | comprehensive car cover    | motor        |
| suresh babu       | home fire and theft        | property     |
| suresh babu       | domestic travel safe       | travel       |
| suresh babu       | international travel guard | travel       |
| suresh babu       | critical illness cover     | health       |
| meena kumari      | term life shield           | life         |
| meena kumari      | whole life secure          | life         |
| meena kumari      | family health plus         | health       |
| meena kumari      | senior citizen care        | health       |
| meena kumari      | two wheeler protect        | motor        |
| meena kumari      | comprehensive car cover    | motor        |
| meena kumari      | home fire and theft        | property     |
| meena kumari      | domestic travel safe       | travel       |
| meena kumari      | international travel guard | travel       |
| meena kumari      | critical illness cover     | health       |
| vijay anand       | term life shield           | life         |
| vijay anand       | whole life secure          | life         |
| vijay anand       | family health plus         | health       |
| vijay anand       | senior citizen care        | health       |
| vijay anand       | two wheeler protect        | motor        |
| vijay anand       | comprehensive car cover    | motor        |
| vijay anand       | home fire and theft        | property     |
| vijay anand       | domestic travel safe       | travel       |
| vijay anand       | international travel guard | travel       |
| vijay anand       | critical illness cover     | health       |
| anitha devi       | term life shield           | life         |
| anitha devi       | whole life secure          | life         |
| anitha devi       | family health plus         | health       |
| anitha devi       | senior citizen care        | health       |
| anitha devi       | two wheeler protect        | motor        |
| anitha devi       | comprehensive car cover    | motor        |
| anitha devi       | home fire and theft        | property     |
| anitha devi       | domestic travel safe       | travel       |
| anitha devi       | international travel guard | travel       |
| anitha devi       | critical illness cover     | health       |
| ramesh krishnan   | term life shield           | life         |
| ramesh krishnan   | whole life secure          | life         |
| ramesh krishnan   | family health plus         | health       |
| ramesh krishnan   | senior citizen care        | health       |
| ramesh krishnan   | two wheeler protect        | motor        |
| ramesh krishnan   | comprehensive car cover    | motor        |
| ramesh krishnan   | home fire and theft        | property     |
| ramesh krishnan   | domestic travel safe       | travel       |
| ramesh krishnan   | international travel guard | travel       |
| ramesh krishnan   | critical illness cover     | health       |
| lakshmi narayanan | term life shield           | life         |
| lakshmi narayanan | whole life secure          | life         |
| lakshmi narayanan | family health plus         | health       |
| lakshmi narayanan | senior citizen care        | health       |
| lakshmi narayanan | two wheeler protect        | motor        |
| lakshmi narayanan | comprehensive car cover    | motor        |
| lakshmi narayanan | home fire and theft        | property     |
| lakshmi narayanan | domestic travel safe       | travel       |
| lakshmi narayanan | international travel guard | travel       |
| lakshmi narayanan | critical illness cover     | health       |
+-------------------+----------------------------+--------------+
