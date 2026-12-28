-- Task 1: check the seat with SELECT ... FOR UPDATE, insert the booking and update the seat status.
delimiter $$

create procedure book_seat(
    in p_flight_id int,
    in p_seat_no varchar(10),
    in p_passenger_name varchar(100),
    in p_fare decimal(10,2)
)
begin
    declare v_status varchar(20);
    declare v_seat_found int default 1;

    declare continue handler for not found
        set v_seat_found = 0;

    declare exit handler for sqlexception
    begin
        rollback;
        resignal;
    end;

    if p_fare is null or p_fare <= 0 then
        signal sqlstate '45000'
            set message_text = 'Fare must be greater than zero';
    end if;

    if p_passenger_name is null or trim(p_passenger_name) = '' then
        signal sqlstate '45000'
            set message_text = 'Passenger name is required';
    end if;

    start transaction;

    set v_seat_found = 1;

    select seat_status
    into v_status
    from seat
    where flight_id = p_flight_id
      and seat_no = p_seat_no
    for update;

    if v_seat_found = 0 then
        signal sqlstate '45000'
            set message_text = 'Seat does not exist';
    end if;

    if v_status <> 'available' then
        signal sqlstate '45000'
            set message_text = 'Seat is already booked';
    end if;

    insert into booking
    (flight_id, seat_no, passenger_name, fare)
    values
    (p_flight_id, p_seat_no, p_passenger_name, p_fare);

    update seat
    set seat_status = 'booked'
    where flight_id = p_flight_id
      and seat_no = p_seat_no;

    commit;

    select 'Booking successful' as result;
end $$

delimiter ;

call book_seat(1, '1A', 'Arun Kumar', 5500.00);
+--------------------+
| result             |
+--------------------+
| Booking successful |
+--------------------+
select flight_id, seat_no, seat_status
from seat
where flight_id = 1 and seat_no = '1A';
+-----------+---------+-------------+
| flight_id | seat_no | seat_status |
+-----------+---------+-------------+
|         1 | 1A      | booked      |
+-----------+---------+-------------+
select *
from booking
where flight_id = 1 and seat_no = '1A';
+------------+-----------+---------+----------------+---------+---------------------+
| booking_id | flight_id | seat_no | passenger_name | fare    | booking_time        |
+------------+-----------+---------+----------------+---------+---------------------+
|          1 |         1 | 1A      | Arun Kumar     | 5500.00 | 2026-12-28 12:25:01 |
+------------+-----------+---------+----------------+---------+---------------------+
-- Task 2: Two-session concurrency experiment.

select flight_id, seat_no, seat_status
from seat
where flight_id = 1 and seat_no = '1B';
+-----------+---------+-------------+
| flight_id | seat_no | seat_status |
+-----------+---------+-------------+
|         1 | 1B      | available   |
+-----------+---------+-------------+
select flight_id, seat_no, count(*) as booking_count
from booking
where flight_id = 1 and seat_no = '1B'
group by flight_id, seat_no;
Output:-
Empty set (0.00 sec)
