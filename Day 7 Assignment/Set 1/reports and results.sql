-- task 1: ten business questions using joins

-- 1. find shipments delayed by more than two days with carrier names.
select
    s.shipment_id,
    c.carrier_name,
    s.expected_delivery_date,
    s.actual_delivery_date,
    datediff(s.actual_delivery_date, s.expected_delivery_date) as delay_days
from shipments s
inner join carriers c
    on s.carrier_id = c.carrier_id
where s.actual_delivery_date is not null
  and datediff(s.actual_delivery_date, s.expected_delivery_date) > 2;
+-------------+-------------------+------------------------+----------------------+------------+
| shipment_id | carrier_name      | expected_delivery_date | actual_delivery_date | delay_days |
+-------------+-------------------+------------------------+----------------------+------------+
|         102 | blue dart express | 2026-12-05             | 2026-12-09           |          4 |
|         104 | metro cargo       | 2026-12-07             | 2026-12-11           |          4 |
|         106 | rapid transit     | 2026-12-10             | 2026-12-14           |          4 |
|         110 | blue dart express | 2026-12-14             | 2026-12-18           |          4 |
+-------------+-------------------+------------------------+----------------------+------------+
-- 2. display each shipment with its customer and origin and destination hubs.
select
    s.shipment_id,
    cu.customer_name,
    oh.hub_name as origin_hub,
    dh.hub_name as destination_hub
from shipments s
inner join customers cu
    on s.customer_id = cu.customer_id
inner join hubs oh
    on s.origin_hub_id = oh.hub_id
inner join hubs dh
    on s.destination_hub_id = dh.hub_id;
+-------------+-------------------+----------------+-----------------+
| shipment_id | customer_name     | origin_hub     | destination_hub |
+-------------+-------------------+----------------+-----------------+
|         101 | arjun traders     | madurai hub    | chennai hub     |
|         102 | arjun traders     | madurai hub    | bengaluru hub   |
|         103 | arjun traders     | madurai hub    | coimbatore hub  |
|         104 | meera textiles    | chennai hub    | hyderabad hub   |
|         105 | meera textiles    | chennai hub    | kochi hub       |
|         106 | kiran electronics | bengaluru hub  | mumbai hub      |
|         107 | vijay exports     | bengaluru hub  | pune hub        |
|         108 | priya organics    | coimbatore hub | madurai hub     |
|         109 | rohan motors      | coimbatore hub | chennai hub     |
|         110 | ananya retail     | hyderabad hub  | bengaluru hub   |
+-------------+-------------------+----------------+-----------------+
-- 3. find hubs that have no outbound shipments.
select
    h.hub_id,
    h.hub_name
from hubs h
left join shipments s
    on h.hub_id = s.origin_hub_id
where s.shipment_id is null;
+--------+-------------+
| hub_id | hub_name    |
+--------+-------------+
|      6 | kochi hub   |
|      7 | mumbai hub  |
|      8 | pune hub    |
|      9 | delhi hub   |
|     10 | kolkata hub |
+--------+-------------+
-- 4. list every carrier, including carriers that have no shipments.
select
    c.carrier_id,
    c.carrier_name,
    s.shipment_id
from shipments s
right join carriers c
    on s.carrier_id = c.carrier_id
order by c.carrier_id;
+------------+-------------------+-------------+
| carrier_id | carrier_name      | shipment_id |
+------------+-------------------+-------------+
|          1 | swift logistics   |         101 |
|          1 | swift logistics   |         109 |
|          2 | blue dart express |         102 |
|          2 | blue dart express |         110 |
|          3 | apex freight      |         103 |
|          4 | metro cargo       |         104 |
|          5 | global haul       |         105 |
|          6 | rapid transit     |         106 |
|          7 | prime movers      |         107 |
|          8 | star shipping     |         108 |
|          9 | coastal lines     |        NULL |
|         10 | vertex couriers   |        NULL |
+------------+-------------------+-------------+
-- 5. display employees with their supervisors (self join).
select
    e.employee_id,
    e.employee_name,
    sup.employee_name as supervisor_name
from employees e
left join employees sup
    on e.supervisor_id = sup.employee_id;
+-------------+-------------------+-------------------+
| employee_id | employee_name     | supervisor_name   |
+-------------+-------------------+-------------------+
|           1 | rajesh kumar      | NULL              |
|           2 | lakshmi narayanan | rajesh kumar      |
|           3 | deepak sharma     | rajesh kumar      |
|           4 | kavitha rao       | lakshmi narayanan |
|           5 | senthil nathan    | lakshmi narayanan |
|           6 | pooja verma       | deepak sharma     |
|           7 | arvind swamy      | deepak sharma     |
|           8 | nisha patel       | kavitha rao       |
|           9 | manoj tiwari      | senthil nathan    |
|          10 | swathi menon      | pooja verma       |
+-------------+-------------------+-------------------+
-- 6. list all customers and any shipments they have made.
select
    cu.customer_id,
    cu.customer_name,
    s.shipment_id,
    s.shipping_cost
from customers cu
left join shipments s
    on cu.customer_id = s.customer_id;
+-------------+-------------------+-------------+---------------+
| customer_id | customer_name     | shipment_id | shipping_cost |
+-------------+-------------------+-------------+---------------+
|           1 | arjun traders     |         101 |       1500.00 |
|           1 | arjun traders     |         102 |       2200.00 |
|           1 | arjun traders     |         103 |       1800.00 |
|           2 | meera textiles    |         104 |       3100.00 |
|           2 | meera textiles    |         105 |       2500.00 |
|           3 | kiran electronics |         106 |       4200.00 |
|           4 | vijay exports     |         107 |       3600.00 |
|           5 | priya organics    |         108 |       1950.00 |
|           6 | rohan motors      |         109 |       2800.00 |
|           7 | ananya retail     |         110 |       3300.00 |
|           8 | karthik pharma    |        NULL |          NULL |
|           9 | divya foods       |        NULL |          NULL |
|          10 | suresh hardware   |        NULL |          NULL |
+-------------+-------------------+-------------+---------------+
-- 7. show delivery events with the related shipment and hub details.
select
    de.event_id,
    de.event_type,
    de.event_date,
    s.shipment_id,
    h.hub_name
from delivery_events de
inner join shipments s
    on de.shipment_id = s.shipment_id
inner join hubs h
    on de.hub_id = h.hub_id;
+----------+------------+------------+-------------+---------------+
| event_id | event_type | event_date | shipment_id | hub_name      |
+----------+------------+------------+-------------+---------------+
|        1 | picked up  | 2026-12-01 |         101 | madurai hub   |
|        2 | delivered  | 2026-12-04 |         101 | chennai hub   |
|        3 | picked up  | 2026-12-02 |         102 | madurai hub   |
|        4 | delivered  | 2026-12-09 |         102 | bengaluru hub |
|        5 | dispatched | 2026-12-03 |         103 | madurai hub   |
|        6 | in transit | 2026-12-05 |         104 | chennai hub   |
|        7 | delivered  | 2026-12-08 |         105 | kochi hub     |
|        8 | dispatched | 2026-12-06 |         106 | bengaluru hub |
|        9 | delivered  | 2026-12-12 |         107 | pune hub      |
|       10 | delivered  | 2026-12-13 |         109 | chennai hub   |
+----------+------------+------------+-------------+---------------+
-- 8. find shipments that do not have any recorded delivery events.
select
    s.shipment_id,
    s.shipment_date,
    s.expected_delivery_date
from shipments s
left join delivery_events de
    on s.shipment_id = de.shipment_id
where de.event_id is null;
+-------------+---------------+------------------------+
| shipment_id | shipment_date | expected_delivery_date |
+-------------+---------------+------------------------+
|         108 | 2026-12-08    | 2026-12-12             |
|         110 | 2026-12-10    | 2026-12-14             |
+-------------+---------------+------------------------+
-- 9. list all hubs and the shipments arriving at each hub, including hubs
select
    h.hub_id,
    h.hub_name,
    s.shipment_id,
    s.customer_id
from hubs h
left join shipments s
    on h.hub_id = s.destination_hub_id;
+--------+----------------+-------------+-------------+
| hub_id | hub_name       | shipment_id | customer_id |
+--------+----------------+-------------+-------------+
|      1 | madurai hub    |         108 |           5 |
|      2 | chennai hub    |         101 |           1 |
|      2 | chennai hub    |         109 |           6 |
|      3 | bengaluru hub  |         102 |           1 |
|      3 | bengaluru hub  |         110 |           7 |
|      4 | coimbatore hub |         103 |           1 |
|      5 | hyderabad hub  |         104 |           2 |
|      6 | kochi hub      |         105 |           2 |
|      7 | mumbai hub     |         106 |           3 |
|      8 | pune hub       |         107 |           4 |
|      9 | delhi hub      |        NULL |        NULL |
|     10 | kolkata hub    |        NULL |        NULL |
+--------+----------------+-------------+-------------+
-- 10. compare shipments sent by the same customer (self join).
select
    s1.customer_id,
    s1.shipment_id as first_shipment,
    s2.shipment_id as second_shipment,
    s1.shipping_cost as first_shipping_cost,
    s2.shipping_cost as second_shipping_cost
from shipments s1
inner join shipments s2
    on s1.customer_id = s2.customer_id
   and s1.shipment_id < s2.shipment_id;
+-------------+----------------+-----------------+---------------------+----------------------+
| customer_id | first_shipment | second_shipment | first_shipping_cost | second_shipping_cost |
+-------------+----------------+-----------------+---------------------+----------------------+
|           1 |            101 |             102 |             1500.00 |              2200.00 |
|           1 |            101 |             103 |             1500.00 |              1800.00 |
|           1 |            102 |             103 |             2200.00 |              1800.00 |
|           2 |            104 |             105 |             3100.00 |              2500.00 |
+-------------+----------------+-----------------+---------------------+----------------------+

-- task 2: use in, exists, any and all

 --1. customers who have shipped to every hub (using in).
select
    cu.customer_id,
    cu.customer_name
from customers cu
where cu.customer_id in (
    select s.customer_id
    from shipments s
    group by s.customer_id
    having count(distinct s.destination_hub_id) = (
        select count(*)
        from hubs
    )
);

 -- 2. the same "every hub" requirement using exists.
select
    cu.customer_id,
    cu.customer_name
from customers cu
where not exists (
    select 1
    from hubs h
    where not exists (
        select 1
        from shipments s
        where s.customer_id = cu.customer_id
          and s.destination_hub_id = h.hub_id
    )
);

-- 3. carriers whose average delivery delay is above the overall average.
select
    c.carrier_id,
    c.carrier_name,
    avg(datediff(s.actual_delivery_date, s.expected_delivery_date)) as avg_delay
from carriers c
inner join shipments s
    on c.carrier_id = s.carrier_id
where s.actual_delivery_date is not null
group by c.carrier_id, c.carrier_name
having avg(datediff(s.actual_delivery_date, s.expected_delivery_date)) > any (
    select avg(datediff(actual_delivery_date, expected_delivery_date))
    from shipments
    where actual_delivery_date is not null
);
+------------+-------------------+-----------+
| carrier_id | carrier_name      | avg_delay |
+------------+-------------------+-----------+
|          2 | blue dart express |    4.0000 |
|          4 | metro cargo       |    4.0000 |
|          6 | rapid transit     |    4.0000 |
+------------+-------------------+-----------+
-- 4. same average-delay comparison using all.
select
    c.carrier_id,
    c.carrier_name,
    avg(datediff(s.actual_delivery_date, s.expected_delivery_date)) as avg_delay
from carriers c
inner join shipments s
    on c.carrier_id = s.carrier_id
where s.actual_delivery_date is not null
group by c.carrier_id, c.carrier_name
having avg(datediff(s.actual_delivery_date, s.expected_delivery_date)) > all (
    select avg(datediff(actual_delivery_date, expected_delivery_date))
    from shipments
    where actual_delivery_date is not null
);
+------------+-------------------+-----------+
| carrier_id | carrier_name      | avg_delay |
+------------+-------------------+-----------+
|          2 | blue dart express |    4.0000 |
|          4 | metro cargo       |    4.0000 |
|          6 | rapid transit     |    4.0000 |
+------------+-------------------+-----------+

-- task 3: rewrite two subqueries as joins
select
    cu.customer_id,
    cu.customer_name
from customers cu
where exists (
    select 1
    from shipments s
    where s.customer_id = cu.customer_id
);
+-------------+-------------------+
| customer_id | customer_name     |
+-------------+-------------------+
|           1 | arjun traders     |
|           2 | meera textiles    |
|           3 | kiran electronics |
|           4 | vijay exports     |
|           5 | priya organics    |
|           6 | rohan motors      |
|           7 | ananya retail     |
+-------------+-------------------+
-- 1.distinct avoids repeating customers with many shipments.
select distinct
    cu.customer_id,
    cu.customer_name
from customers cu
inner join shipments s
    on cu.customer_id = s.customer_id;
+-------------+-------------------+
| customer_id | customer_name     |
+-------------+-------------------+
|           1 | arjun traders     |
|           2 | meera textiles    |
|           3 | kiran electronics |
|           4 | vijay exports     |
|           5 | priya organics    |
|           6 | rohan motors      |
|           7 | ananya retail     |
+-------------+-------------------+
--2. subquery version: hubs with no outbound shipments.
select
    h.hub_id,
    h.hub_name
from hubs h
where not exists (
    select 1
    from shipments s
    where s.origin_hub_id = h.hub_id
);
+--------+-------------+
| hub_id | hub_name    |
+--------+-------------+
|      6 | kochi hub   |
|      7 | mumbai hub  |
|      8 | pune hub    |
|      9 | delhi hub   |
|     10 | kolkata hub |
+--------+-------------+

-- task 4: second-highest distinct shipping cost per origin hub.
select
    s1.origin_hub_id,
    h.hub_name,
    s1.shipping_cost as second_highest_shipping_cost
from shipments s1
inner join hubs h
    on s1.origin_hub_id = h.hub_id
where s1.shipping_cost is not null
  and 1 = (
      select count(distinct s2.shipping_cost)
      from shipments s2
      where s2.origin_hub_id = s1.origin_hub_id
        and s2.shipping_cost > s1.shipping_cost
  )
order by s1.origin_hub_id;
+---------------+----------------+------------------------------+
| origin_hub_id | hub_name       | second_highest_shipping_cost |
+---------------+----------------+------------------------------+
|             1 | madurai hub    |                      1800.00 |
|             2 | chennai hub    |                      2500.00 |
|             3 | bengaluru hub  |                      3600.00 |
|             4 | coimbatore hub |                      1950.00 |
+---------------+----------------+------------------------------+
