with valid_orders as (
    select * from {{ ref('int_valid_order_groups') }} where is_valid_order
),
promoted_lines as (
    select * from {{ ref('int_promoted_order_lines') }}
),
warehouse_defaults as (
    select paramvalue as default_warehouse_code
    from {{ source('retail_base', 'config_param') }}
    where paramkey = 'default.warehouse.code'
),
warehouses as (
    select warehouseid as warehouse_id, warehousecode as warehouse_code
    from {{ source('retail_base', 'warehouse') }}
),
aggregated as (
    select
        vo.external_order_ref as order_no,
        vo.customer_id,
        vo.order_date,
        vo.currency_code,
        vo.promo_code,
        min(pl.promotion_id) as promotion_id,
        count(*) as line_count,
        sum(pl.qty) as units_ordered,
        round(sum(pl.gross_line_amount), 4) as subtotal,
        round(sum(pl.line_discount), 4) as discount_total,
        round(sum(pl.net_line_amount), 4) as net_revenue,
        round(sum(pl.qty * coalesce(pl.unit_cost, 0)), 4) as estimated_cost,
        round(sum(pl.net_line_amount) - sum(pl.qty * coalesce(pl.unit_cost, 0)), 4) as estimated_margin
    from valid_orders vo
    join promoted_lines pl
        on vo.external_order_ref = pl.external_order_ref
    group by
        vo.external_order_ref,
        vo.customer_id,
        vo.order_date,
        vo.currency_code,
        vo.promo_code
)
select
    a.order_no,
    a.customer_id,
    a.order_date,
    a.currency_code,
    coalesce(w.warehouse_id, 1) as warehouse_id,
    a.promo_code,
    a.promotion_id,
    a.line_count,
    a.units_ordered,
    a.subtotal,
    a.discount_total,
    a.net_revenue,
    a.estimated_cost,
    a.estimated_margin
from aggregated a
left join warehouse_defaults wd
    on 1 = 1
left join warehouses w
    on wd.default_warehouse_code = w.warehouse_code

