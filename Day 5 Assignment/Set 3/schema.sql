create database set3;
use set3;

create table patient (
    patient_id int unsigned not null auto_increment primary key,
    full_name varchar(120) not null,
    date_of_birth date null,
    phone varchar(20) null,
    email varchar(254) null unique,
    address_line varchar(180) not null,
    city varchar(60) not null,
    state varchar(60) not null,
    postal_code varchar(12) not null
) engine=innodb;

create table department (
    department_id int unsigned not null auto_increment primary key,
    department_name varchar(100) not null unique,
    location varchar(100) null
) engine=innodb;

create table doctor (
    doctor_id int not null auto_increment primary key,
    department_id int not null,
    doctor_name varchar(120) not null,
    specialization varchar(100) not null,
    phone varchar(20) null,
    email varchar(200) null unique,
    constraint fk_doctor_department foreign key (department_id)
        references department(department_id)
        on update cascade on delete restrict
) engine=innodb;

create table visit (
    visit_id int not null auto_increment primary key,
    patient_id int not null,
    doctor_id int not null,
    visit_date date not null,
    diagnosis text not null,
    prescription text null,
    visit_status varchar(10) not null default 'open',
    constraint fk_visit_patient foreign key (patient_id)
        references patient(patient_id)
        on update cascade on delete restrict,
    constraint fk_visit_doctor foreign key (doctor_id)
        references doctor(doctor_id)
        on update cascade on delete restrict
) engine=innodb;

create table billing (
    billing_id int not null auto_increment primary key,
    visit_id int not null unique,
    bill_amount decimal(12,2) not null default 0.00,
    payment_status varchar(12) not null default 'open',
    billed_on date not null,
    constraint chk_bill_amount check (bill_amount >= 0.00),
) engine=innodb;
