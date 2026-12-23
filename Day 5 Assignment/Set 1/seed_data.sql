use set1;

insert into suppliers (supplier_name, supplier_phone) values
('apex supplies', '9000000001'),
('bright traders', '9000000002'),
('city wholesale', '9000000003'),
('delta distributors', '9000000004'),
('everest goods', '9000000005'),
('freshline supply', '9000000006'),
('global merchants', '9000000007'),
('horizon products', '9000000008'),
('indus suppliers', '9000000009'),
('jupiter trading', '9000000010');

insert into categories (category_name) values
('electronics'), ('home appliances'), ('grocery'), ('stationery'),
('clothing'), ('footwear'), ('sports'), ('personal care'),
('furniture'), ('toys');

insert into warehouses (warehouse_name) values
('madurai central'), ('chennai north'), ('coimbatore hub'),
('trichy store'), ('salem depot'), ('tirunelveli store'),
('erode warehouse'), ('vellore hub'), ('thanjavur depot'),
('dindigul store');

insert into products (sku, product_name, category_id, supplier_id) values
('sku1001', 'wireless mouse', 1, 1),
('sku1002', 'electric kettle', 2, 2),
('sku1003', 'rice 5 kg', 3, 3),
('sku1004', 'notebook pack', 4, 4),
('sku1005', 'cotton t-shirt', 5, 5),
('sku1006', 'running shoes', 6, 6),
('sku1007', 'cricket bat', 7, 7),
('sku1008', 'shampoo  bottle', 8, 8),
('sku1009', 'study table', 9, 9),
('sku1010', 'building blocks', 10, 10);

insert into inventory (sku, warehouse_id, quantity, reorder_level) values
('sku1001', 1, 45, 10),
('sku1002', 2, 20, 5),
('sku1003', 3, 80, 15),
('sku1004', 4, 100, 20),
('sku1005', 5, 35, 8),
('sku1006', 6, 18, 6),
('sku1007', 7, 12, 4),
('sku1008', 8, 60, 12),
('sku1009', 9, 9, 3),
('sku1010', 10, 25, 5);
