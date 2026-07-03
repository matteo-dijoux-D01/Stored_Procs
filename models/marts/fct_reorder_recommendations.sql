with config as (
    select
        max(case when paramkey = 'reorder.default.point' then try_to_number(paramvalue) end) as reorder_default_point,
        max(case when paramkey = 'reorder.default.qty' then try_to_number(paramvalue) end) as reorder_default_qty
    from {{ source('retail_base', 'config_param') }}
),
stock as (
    select * from {{ ref('stg_stock_level') }}
),
products as (
    select * from {{ ref('stg_products') }}
),
warehouses as (
    select warehouseid as warehouse_id, warehousecode as warehouse_code, warehousename as warehouse_name
    from {{ source('retail_base', 'warehouse') }}
),
reorder_candidates as (
    select
        s.warehouse_id,
        w.warehouse_code,
        w.warehouse_name,
        s.product_id,
        p.sku,
        p.product_name,
        p.supplier_id,
        p.supplier_name,
        coalesce(s.reorder_point, c.reorder_default_point, 10) as reorder_point,
        coalesce(s.reorder_qty, c.reorder_default_qty, 50) as reorder_qty,
        s.qty_on_hand,
        s.qty_allocated,
        s.qty_on_order,
        s.qty_on_hand - s.qty_allocated as qty_available,
        iff(
            s.qty_on_hand - s.qty_allocated + s.qty_on_order <= coalesce(s.reorder_point, c.reorder_default_point, 10),
            true,
            false
        ) as needs_reorder
    from stock s
    join products p
        on s.product_id = p.product_id
    left join warehouses w
        on s.warehouse_id = w.warehouse_id
    left join config c
        on 1 = 1
)
select *
from reorder_candidates
where needs_reorder

