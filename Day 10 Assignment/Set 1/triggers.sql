create database retaildb;

use retaildb;

create table product_price (
    product_id int primary key,
    product_name varchar(100) not null,
    cost_price decimal(10,2) not null,
    selling_price decimal(10,2) not null
) engine=innodb;

create table price_audit (
    audit_id int auto_increment primary key,
    product_id int not null,
    old_price decimal(10,2) not null,
    new_price decimal(10,2) not null,
    changed_by varchar(100) not null,
    changed_at timestamp default current_timestamp,
    foreign key (product_id) references product_price(product_id)
) engine=innodb;

insert into product_price values
(1, 'laptop', 40000.00, 45000.00),
(2, 'keyboard', 500.00, 750.00),
(3, 'mouse', 300.00, 450.00),
(4, 'monitor', 8000.00, 9500.00),
(5, 'printer', 5000.00, 6000.00);

delimiter $$

create trigger before_price_update
before update on product_price
for each row
begin
    if new.selling_price < new.cost_price then
        signal sqlstate '45000'
        set message_text = 'selling price cannot be below cost price';
    end if;
end $$

delimiter ;

delimiter $$

create trigger after_price_update
after update on product_price
for each row
begin
    if not (old.selling_price <=> new.selling_price) then
        insert into price_audit
        (product_id, old_price, new_price, changed_by, changed_at)
        values
        (old.product_id,
         old.selling_price,
         new.selling_price,
         user(),
         current_timestamp);
    end if;
end $$
delimiter ;

delimiter ;
