-- Task 2: Products whose stock is below the average stock
-- of products in the same category.
select
    p.product_id,
    p.product_name,
    c.category_name,
    p.stock
from product p
join category c on p.category_id = c.category_id
where p.stock < (
    select avg(p2.stock)
    from product p2
    where p2.category_id = p.category_id
)
order by c.category_name, p.stock;
+------------+--------------+-----------------+-------+
| product_id | product_name | category_name   | stock |
+------------+--------------+-----------------+-------+
|        203 | Jacket       | Clothing        |     6 |
|        202 | Jeans        | Clothing        |    12 |
|        104 | USB Cable    | Electronics     |     5 |
|        103 | Headphones   | Electronics     |     8 |
|        303 | Toaster      | Home Appliances |     4 |
+------------+--------------+-----------------+-------+
-- Task 3: Rank products by sales within each category.
with product_sales as (
    select
        p.product_id,
        p.product_name,
        p.category_id,
        c.category_name,
        coalesce(sum(oi.quantity), 0) as total_units_sold
    from product p
    join category c on p.category_id = c.category_id
    left join order_item oi on p.product_id = oi.product_id
    left join orders o on oi.order_id = o.order_id
        and o.payment_status = 'paid'
        and o.order_status = 'confirmed'
    group by
        p.product_id,
        p.product_name,
        p.category_id,
        c.category_name
),
ranked_products as (
    select
        product_id,
        product_name,
        category_id,
        category_name,
        total_units_sold,
        row_number() over (
            partition by category_id
            order by total_units_sold desc, product_id
        ) as product_rank
    from product_sales
)
select
    category_name,
    product_id,
    product_name,
    total_units_sold,
    product_rank
from ranked_products
where product_rank <= 3
order by category_name, product_rank;
+-----------------+------------+-----------------+------------------+--------------+
| category_name   | product_id | product_name    | total_units_sold | product_rank |
+-----------------+------------+-----------------+------------------+--------------+
| Clothing        |        201 | T-Shirt         |                9 |            1 |
| Clothing        |        204 | Cap             |                5 |            2 |
| Clothing        |        202 | Jeans           |                3 |            3 |
| Electronics     |        101 | Wireless Mouse  |               12 |            1 |
| Electronics     |        102 | Keyboard        |                4 |            2 |
| Electronics     |        104 | USB Cable       |                4 |            3 |
| Home Appliances |        301 | Mixer Grinder   |                3 |            1 |
| Home Appliances |        302 | Electric Kettle |                3 |            2 |
| Home Appliances |        303 | Toaster         |                2 |            3 |
+-----------------+------------+-----------------+------------------+--------------+
-- Task 4: Month-on-month sales change for each product.

with monthly_sales as (
    select
        oi.product_id,
        p.product_name,
        date_format(o.order_date, '%Y-%m') as sales_month,
        sum(oi.quantity * oi.unit_price) as monthly_revenue
    from order_item oi
    join orders o on oi.order_id = o.order_id
    join product p on oi.product_id = p.product_id
    where o.payment_status = 'paid'
      and o.order_status = 'confirmed'
    group by
        oi.product_id,
        p.product_name,
        date_format(o.order_date, '%Y-%m')
),
sales_comparison as (
    select
        product_id,
        product_name,
        sales_month,
        monthly_revenue,
        lag(monthly_revenue) over (
            partition by product_id
            order by sales_month
        ) as previous_month_revenue,
        lead(monthly_revenue) over (
            partition by product_id
            order by sales_month
        ) as next_month_revenue
    from monthly_sales
)
select
    product_id,
    product_name,
    sales_month,
    monthly_revenue,
    previous_month_revenue,
    monthly_revenue - previous_month_revenue as change_from_previous_month,
    next_month_revenue
from sales_comparison
order by product_id, sales_month;
------------+-----------------+-------------+-----------------+------------------------+----------------------------+--------------------+
| product_id | product_name    | sales_month | monthly_revenue | previous_month_revenue | change_from_previous_month | next_month_revenue |
+------------+-----------------+-------------+-----------------+------------------------+----------------------------+--------------------+
|        101 | Wireless Mouse  | 2026-10     |         1300.00 |                   NULL |                       NULL |            3250.00 |
|        101 | Wireless Mouse  | 2026-12     |         3250.00 |                1300.00 |                    1950.00 |               NULL |
|        102 | Keyboard        | 2026-12     |         2400.00 |                   NULL |                       NULL |               NULL |
|        103 | Headphones      | 2026-10     |         3600.00 |                   NULL |                       NULL |               NULL |
|        104 | USB Cable       | 2026-10     |         1000.00 |                   NULL |                       NULL |               NULL |
|        201 | T-Shirt         | 2026-10     |         2000.00 |                   NULL |                       NULL |            1500.00 |
|        201 | T-Shirt         | 2026-11     |         1500.00 |                2000.00 |                    -500.00 |            1000.00 |
|        201 | T-Shirt         | 2026-12     |         1000.00 |                1500.00 |                    -500.00 |               NULL |
|        202 | Jeans           | 2026-10     |         2800.00 |                   NULL |                       NULL |            1400.00 |
|        202 | Jeans           | 2026-12     |         1400.00 |                2800.00 |                   -1400.00 |               NULL |
|        203 | Jacket          | 2026-11     |         2200.00 |                   NULL |                       NULL |               NULL |
|        204 | Cap             | 2026-11     |         1750.00 |                   NULL |                       NULL |               NULL |
|        301 | Mixer Grinder   | 2026-11     |         6400.00 |                   NULL |                       NULL |            3200.00 |
|        301 | Mixer Grinder   | 2026-12     |         3200.00 |                6400.00 |                   -3200.00 |               NULL |
|        302 | Electric Kettle | 2026-11     |         4800.00 |                   NULL |                       NULL |               NULL |
|        303 | Toaster         | 2026-12     |         3800.00 |                   NULL |                       NULL |               NULL |
+------------+-----------------+-------------+-----------------+------------------------+----------------------------+--------------------+
