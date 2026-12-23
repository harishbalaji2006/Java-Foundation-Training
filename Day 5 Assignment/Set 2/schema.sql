create database set2;
use set2;

create table branch (
    branch_id       int unsigned not null auto_increment primary key,
    branch_code     varchar(12) not null unique,
    branch_name     varchar(100) not null,
    address_line    varchar(150) not null,
    city            varchar(60) not null,
    state           varchar(60) not null,
    postal_code     varchar(12) not null
) engine=innodb;

create table customer (
    customer_id     int unsigned not null auto_increment primary key,
    full_name       varchar(120) not null,
    email           varchar(254) null unique,
    phone           varchar(20) null,
    address_line    varchar(150) not null,
    city            varchar(60) not null,
    state           varchar(60) not null,
    postal_code     varchar(12) not null,
    created_at      date not null
) engine=innodb;

create table relationship_manager (
    manager_id      int unsigned not null auto_increment primary key,
    branch_id       int unsigned not null,
    manager_name    varchar(120) not null,
    email           varchar(254) not null unique,

    constraint uq_manager_branch unique (manager_id, branch_id),
    constraint fk_manager_branch foreign key (branch_id)
        references branch(branch_id)
        on update cascade on delete restrict
) engine=innodb;

create table account (
    account_id      int unsigned not null auto_increment primary key,
    account_number  varchar(20) not null unique,
    branch_id       int unsigned not null,
    manager_id      int unsigned not null,
    account_type    varchar(20) not null,
    balance         decimal(15,2) not null default 0.00,
    opened_on       date not null
    constraint chk_account_balance check (balance >= 0.00),
    constraint fk_account_branch foreign key (branch_id)
        references branch(branch_id)
        on update cascade on delete restrict,
    constraint fk_account_manager_branch foreign key (manager_id, branch_id)
        references relationship_manager(manager_id, branch_id)
        on update cascade on delete restrict,
) engine=innodb;

create table account_holder (
    account_id      int unsigned not null,
    customer_id     int unsigned not null,
    holder_role     varchar(20) not null default 'primary',
    added_on        date not null,
    primary key (account_id, customer_id),
    constraint chk_holder_role
        check (holder_role in ('primary', 'joint', 'minor_guardian')),
    constraint fk_holder_account foreign key (account_id)
        references account(account_id)
        on update cascade on delete restrict,
    constraint fk_holder_customer foreign key (customer_id)
        references customer(customer_id)
        on update cascade on delete restrict
) engine=innodb;
