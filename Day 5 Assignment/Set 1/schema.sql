create database set1;
use set1;

create table suppliers (
    supplier_id int auto_increment primary key,
    supplier_name varchar(100) not null unique,
    supplier_phone varchar(20) not null unique
) engine=innodb;

create table categories (
    category_id int auto_increment primary key,
    category_name varchar(80) not null unique
) engine=innodb;

create table warehouses (
    warehouse_id int auto_increment primary key,
    warehouse_name varchar(100) not null unique
) engine=innodb;

create table products (
    sku varchar(20) primary key,
    product_name varchar(120) not null,
    category_id int not null,
    supplier_id int not null,
    constraint fk_products_category foreign key (category_id) references categories(category_id) on delete restrict on update cascade,
    constraint fk_products_supplier foreign key (supplier_id) references suppliers(supplier_id) on delete restrict on update cascade
) engine=innodb;

create table inventory (
    sku varchar(20) not null,
    warehouse_id int not null,
    quantity int not null default 0 check (quantity >= 0),
    reorder_level int not null default 5 check (reorder_level >= 0),
    primary key (sku, warehouse_id),
    constraint fk_inventory_product foreign key (sku) references products(sku) on delete restrict on update cascade,
    constraint fk_inventory_warehouse foreign key (warehouse_id) references warehouses(warehouse_id) on delete restrict on update cascade
) engine=innodb;

