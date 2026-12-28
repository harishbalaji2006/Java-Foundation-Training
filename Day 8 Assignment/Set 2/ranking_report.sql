-- Task 3: Rank passengers by fare for each flight.
select
    flight_id,
    passenger_name,
    fare,
    rank() over (
        partition by flight_id
        order by fare desc
    ) as fare_rank,
    dense_rank() over (
        partition by flight_id
        order by fare desc
    ) as dense_fare_rank
from booking
order by flight_id, fare desc, passenger_name;
+-----------+----------------+---------+-----------+-----------------+
| flight_id | passenger_name | fare    | fare_rank | dense_fare_rank |
+-----------+----------------+---------+-----------+-----------------+
|         1 | Bala Kumar     | 6000.00 |         1 |               1 |
|         1 | Charan         | 6000.00 |         1 |               1 |
|         1 | Arun Kumar     | 5500.00 |         3 |               2 |
|         1 | Divya          | 4500.00 |         4 |               3 |
|         1 | Ezhil          | 4000.00 |         5 |               4 |
|         2 | Farah          | 7000.00 |         1 |               1 |
|         2 | Gokul          | 6500.00 |         2 |               2 |
|         2 | Harini         | 6500.00 |         2 |               2 |
+-----------+----------------+---------+-----------+-----------------+

-- Task 4: CTE with ranking and running revenue per flight.
with passenger_report as (
    select
        booking_id,
        flight_id,
        passenger_name,
        fare,
        booking_time,
        rank() over (
            partition by flight_id
            order by fare desc
        ) as fare_rank,
        dense_rank() over (
            partition by flight_id
            order by fare desc
        ) as dense_fare_rank,
        sum(fare) over (
            partition by flight_id
            order by booking_time, booking_id
            rows between unbounded preceding and current row
        ) as running_revenue
    from booking
)
select
    booking_id,
    flight_id,
    passenger_name,
    fare,
    fare_rank,
    dense_fare_rank,
    running_revenue
from passenger_report
order by flight_id, booking_time, booking_id;
+------------+-----------+----------------+---------+-----------+-----------------+-----------------+
| booking_id | flight_id | passenger_name | fare    | fare_rank | dense_fare_rank | running_revenue |
+------------+-----------+----------------+---------+-----------+-----------------+-----------------+
|          1 |         1 | Arun Kumar     | 5500.00 |         3 |               2 |         5500.00 |
|          2 |         1 | Bala Kumar     | 6000.00 |         1 |               1 |        11500.00 |
|          3 |         1 | Charan         | 6000.00 |         1 |               1 |        17500.00 |
|          4 |         1 | Divya          | 4500.00 |         4 |               3 |        22000.00 |
|          5 |         1 | Ezhil          | 4000.00 |         5 |               4 |        26000.00 |
|          6 |         2 | Farah          | 7000.00 |         1 |               1 |         7000.00 |
|          7 |         2 | Gokul          | 6500.00 |         2 |               2 |        13500.00 |
|          8 |         2 | Harini         | 6500.00 |         2 |               2 |        20000.00 |
+------------+-----------+----------------+---------+-----------+-----------------+-----------------+
-- Task 5: Correlated subquery.

select
    b.booking_id,
    b.flight_id,
    b.passenger_name,
    b.fare
from booking b
where b.fare > (
    select avg(b2.fare)
    from booking b2
    where b2.flight_id = b.flight_id
)
order by b.flight_id, b.fare desc;
+------------+-----------+----------------+---------+
| booking_id | flight_id | passenger_name | fare    |
+------------+-----------+----------------+---------+
|          2 |         1 | Bala Kumar     | 6000.00 |
|          3 |         1 | Charan         | 6000.00 |
|          1 |         1 | Arun Kumar     | 5500.00 |
|          6 |         2 | Farah          | 7000.00 |
+------------+-----------+----------------+---------+
