use set1;

select supplier_id, supplier_name, supplier_phone from suppliers where supplier_name = 'apex supplies';

update suppliers set supplier_phone = '9888888001' where supplier_name = 'apex supplies';

select supplier_id, supplier_name, supplier_phone from suppliers where supplier_name = 'apex supplies';

select p.sku, p.product_name, i.warehouse_id, i.quantity from products as p left join inventory as i on i.sku = p.sku where p.sku = 'sku1010';

delete from inventory where sku = 'sku1010';

delete from products where sku = 'sku1010';

select p.sku, p.product_name from products as p where p.sku = 'sku1010';
