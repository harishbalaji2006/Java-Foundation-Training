create database sample;
use sample;

create table dummy (
    id int not null auto_increment primary key,
    label varchar(30) not null
) engine=innodb;

insert into dummy (label) values ('label1'), ('label2'), ('label3');
select * from dummy;

start transaction;
delete from dummy where id = 2;
select * from dummy;
rollback;
select * from dummy;

delete from dummy;
insert into dummy (label) values ('after delete');
select * from dummy; 

truncate table dummy;
insert into dummy (label) values ('after truncate');
select * from dummy; 

drop table dummy;
show tables;