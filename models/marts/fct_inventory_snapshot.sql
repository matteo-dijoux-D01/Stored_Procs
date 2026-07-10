with config as (
    select try_to_number(paramvalue) as reorder_default_point
    from {{ source('retail_base', 'config_param') }}
    where paramkey = 'reorder.default.point'
),
stock as (
    select * from {{ ref('stg_stock_level') }}
),
products as (
    select * from {{ ref('stg_products') }}
)
select
    current_date() as snapshot_date,
    s.warehouse_id,
    s.product_id,
    s.qty_on_hand,
    s.qty_allocated,
    s.qty_on_hand - s.qty_allocated as qty_available,
    round(s.qty_on_hand * coalesce(p.unit_cost, 0), 4) as stock_value,
    iff(
        s.qty_on_hand - s.qty_allocated + s.qty_on_order <= coalesce(s.reorder_point, c.reorder_default_point, 10),
        true,
        false
    ) as below_reorder
from stock s
join products p
    on s.product_id = p.product_id
left join config c
    on 1 = 1
