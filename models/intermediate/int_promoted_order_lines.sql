with order_lines as (
    select * from {{ ref('int_order_lines_enriched') }}
),
valid_orders as (
    select * from {{ ref('int_valid_order_groups') }} where is_valid_order
),
promotions as (
    select * from {{ ref('stg_promotions') }} where is_active = 1
),
eligible_lines as (
    select
        ol.external_order_ref,
        ol.customer_no,
        ol.customer_id,
        vo.order_date,
        ol.sku,
        ol.product_id,
        ol.product_name,
        ol.category_id,
        ol.category_name,
        ol.supplier_id,
        ol.qty,
        ol.resolved_unit_price,
        ol.unit_cost,
        vo.currency_code,
        ol.source_system,
        vo.promo_code,
        p.promotion_id,
        p.promo_type,
        p.discount_pct,
        p.discount_amt,
        p.min_spend,
        p.category_id as promo_category_id,
        ol.gross_line_amount,
        sum(ol.gross_line_amount) over (partition by ol.external_order_ref) as order_gross_amount
    from order_lines ol
    join valid_orders vo
        on ol.external_order_ref = vo.external_order_ref
    left join promotions p
        on vo.promo_code = p.promo_code
       and vo.order_date >= p.effective_from
       and (p.effective_to is null or vo.order_date <= p.effective_to)
),
discounted as (
    select
        *,
        case
            when promotion_id is null then 0
            when min_spend is not null and order_gross_amount < min_spend then 0
            when promo_type = 'PCT' and promo_category_id is not null and category_id = promo_category_id
                then round(gross_line_amount * (discount_pct / 100), 4)
            when promo_type = 'PCT' and promo_category_id is null
                then round(gross_line_amount * (discount_pct / 100), 4)
            when promo_type = 'AMOUNT'
                then round(discount_amt * gross_line_amount / nullif(order_gross_amount, 0), 4)
            else 0
        end as line_discount
    from eligible_lines
)
select
    external_order_ref,
    customer_no,
    customer_id,
    order_date,
    sku,
    product_id,
    product_name,
    category_id,
    category_name,
    supplier_id,
    qty,
    resolved_unit_price as unit_price,
    unit_cost,
    currency_code,
    source_system,
    promo_code,
    promotion_id,
    gross_line_amount,
    least(line_discount, gross_line_amount) as line_discount,
    gross_line_amount - least(line_discount, gross_line_amount) as net_line_amount
from discounted

