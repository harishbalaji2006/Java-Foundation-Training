use set1;
-- 1. Duplicate primary key: SKU1001 already exists.
insert into products (sku, product_name, category_id, supplier_id)
values ('sku1001', 'xxxxx', 1, 1);

-- 2. Missing parent: category_id 999 does not exist.
insert into products (sku, product_name, category_id, supplier_id)
values ('sku1099', 'yyyyyy', 186146, 1);

-- 3. Negative quantity violates CHECK (quantity >= 0).
insert into inventory (sku, warehouse_id, quantity, reorder_level)
values ('sku1001', 1, -4, 5);

-- 4. NULL in mandatory column violates NOT NULL.
insert into suppliers (supplier_name, supplier_phone)
values (null, '1111111111');
