-- Test 1: successful single-row insert into a ward with capacity.
insert into admissions
(admission_id, patient_name, ward_id, admission_date, status)
values
(1005, 'elena', 2, '2026-12-23', 'admitted');

select * from wards where ward_id = 2;
select * from admission_audit where admission_id = 1005;

-- Test 2: update an admission and verify OLD/NEW values in the audit.
update admissions
set patient_name = 'elena joseph',
    admission_date = '2026-12-24'
where admission_id = 1005;

select * from admission_audit
where admission_id = 1005
order by audit_id;

-- Test 3: discharge an admitted patient.
update admissions
set status = 'discharged'
where admission_id = 1005;

select * from wards where ward_id = 2;
select * from admission_audit
where admission_id = 1005
order by audit_id;

-- Test 4: delete a discharged admission and verify delete audit.
delete from admissions where admission_id = 1005;

select * from admission_audit
where admission_id = 1005
order by audit_id;

-- Test 5: direct insert into a full ward.
insert into admissions
(admission_id, patient_name, ward_id, admission_date, status)
values
(1006, 'farhan', 1, '2026-12-25', 'admitted');

select * from wards where ward_id = 1;
select * from admissions where admission_id = 1006;

-- Test 6: multi-row INSERT with one row exceeding capacity.
insert into admissions
(admission_id, patient_name, ward_id, admission_date, status)
values
(1101, 'geetha', 3, '2026-12-26', 'admitted'),
(1102, 'hari', 3, '2026-12-26', 'admitted'),
(1103, 'isha', 3, '2026-12-26', 'admitted');


-- Test 7: valid multi-row INSERT within available capacity.
insert into admissions
(admission_id, patient_name, ward_id, admission_date, status)
values
(1201, 'jaya', 3, '2026-12-27', 'admitted'),
(1202, 'kiran', 3, '2026-12-27', 'admitted');

select * from wards where ward_id = 3;
select * from admission_audit
where admission_id in (1201, 1202)
order by audit_id;
