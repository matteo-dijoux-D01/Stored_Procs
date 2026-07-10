with raw_orders as (
    select * from {{ ref('stg_raw_orders') }}
),
customers as (
    select * from {{ ref('stg_customers') }}
),
products as (
    select * from {{ ref('stg_products') }}
),
validated as (
    select
        ro.external_order_ref,
        ro.customer_no,
        c.customer_id,
        ro.order_date,
        ro.sku,
        p.product_id,
        p.product_name,
        p.category_id,
        p.category_name,
        p.supplier_id,
        ro.qty,
        ro.unit_price as imported_unit_price,
        p.list_price,
        p.unit_cost,
        ro.promo_code,
        ro.currency_code,
        ro.source_system,
        case
            when ro.customer_no is null then 'missing customer no'
            when c.customer_id is null then 'unknown customer ' || ro.customer_no
            when p.product_id is null then 'unknown sku ' || coalesce(ro.sku, '(null)')
            when ro.qty is null or ro.qty <= 0 then 'bad qty'
            when ro.order_date is null then 'bad order date'
            else null
        end as reject_reason
    from raw_orders ro
    left join customers c
        on ro.customer_no = c.customer_no
       and upper(c.status) = 'ACTIVE'
    left join products p
        on ro.sku = p.sku
       and upper(p.status) = 'ACTIVE'
),
priced as (
    select
        *,
        coalesce(imported_unit_price, list_price) as resolved_unit_price,
        coalesce(imported_unit_price, list_price, 0) * qty as gross_line_amount
    from validated
)
select *
from priced
