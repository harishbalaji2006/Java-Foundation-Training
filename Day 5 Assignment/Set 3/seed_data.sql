use set3;

insert into department (department_name, location) values
('cardiology', 'block a, floor 2'),
('orthopaedics', 'block b, floor 1'),
('general medicine', 'block a, floor 1');

insert into patient
(full_name, date_of_birth, phone, email, address_line, city, state, postal_code)
values
('asha kumar', '1988-04-12', '9876501101', 'asha@example.com', '14 lake road', 'madurai', 'tamil nadu', '625020'),
('vikram raj', '1975-09-23', '9876501102', 'vikram@example.com', '8 temple street', 'madurai', 'tamil nadu', '625001'),
('nila devi', '1996-01-07', '9876501103', 'nila@example.com', '22 park avenue', 'chennai', 'tamil nadu', '600028'),
('suresh babu', '1967-12-19', '9876501104', 'suresh@example.com', '5 market road', 'madurai', 'tamil nadu', '625016');

insert into doctor
(department_id, doctor_name, specialization, phone, email)
values
(1, 'dr. meena shah', 'cardiology', '9000011101', 'meena.shah@hospital.example'),
(2, 'dr. arvind rao', 'orthopaedics', '9000011102', 'arvind.rao@hospital.example'),
(3, 'dr. farah ali', 'internal medicine', '9000011103', 'farah.ali@hospital.example');

insert into visit
(patient_id, doctor_id, visit_date, diagnosis, prescription, visit_status)
values
(1, 1, '2026-12-03', 'hypertension review', 'continue prescribed medication; monitor bp.', default),
(2, 2, '2026-12-08', 'knee pain', 'rest and physiotherapy review.', 'in_progress'),
(3, 3, '2026-11-14', 'seasonal viral infection', 'fluids and rest.', 'closed'),
(4, 1, '2026-12-17', 'chest discomfort assessment', 'further tests advised.', default),
(1, 3, '2026-10-22', 'routine health review', 'follow-up in three months.', 'closed');

insert into billing (visit_id, bill_amount, payment_status, billed_on)
values
(1, 850.00, 'open', '2026-12-03'),
(2, 1450.00, 'partial', '2026-12-08'),
(3, 600.00, 'paid', '2026-11-14'),
(4, 2200.00, default, '2026-12-17'),
(5, 500.00, 'paid', '2026-10-22');

update visit
set visit_status = 'closed'
where visit_id = 1;

delete from billing where billing_id = 5;

select distinct p.patient_id, p.full_name, v.visit_date, v.diagnosis
from patient as p
join visit as v on v.patient_id = p.patient_id
where v.visit_date >= '2026-12-01'
  and v.visit_date < '2027-01-01'
order by v.visit_date;

select d.department_name, doc.doctor_id, doc.doctor_name, doc.specialization
from department as d
join doctor as doc on doc.department_id = d.department_id
order by d.department_name, doc.doctor_name;