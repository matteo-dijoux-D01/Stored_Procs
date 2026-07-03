with line_validation as (
    select * from {{ ref('int_order_lines_enriched') }}
),
order_rollup as (
    select
        external_order_ref,
        max(customer_no) as customer_no,
        max(customer_id) as customer_id,
        max(order_date) as order_date,
        max(currency_code) as currency_code,
        max(promo_code) as promo_code,
        max(source_system) as source_system,
        count(*) as line_count,
        sum(case when reject_reason is not null then 1 else 0 end) as rejected_line_count
    from line_validation
    group by 1
)
select
    *,
    rejected_line_count = 0 as is_valid_order
from order_rollup
where external_order_ref is not null
