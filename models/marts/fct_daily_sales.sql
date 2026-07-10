select
    o.order_date as summary_date,
    o.warehouse_id,
    l.category_id,
    count(distinct o.order_no) as order_count,
    sum(l.qty) as units_sold,
    round(sum(l.gross_line_amount), 4) as gross_revenue,
    round(sum(l.line_discount), 4) as discount_total,
    round(sum(l.net_line_amount), 4) as net_revenue,
    round(sum(l.net_line_amount - (l.qty * coalesce(l.unit_cost, 0))), 4) as est_margin
from {{ ref('fct_orders') }} o
join {{ ref('fct_order_lines') }} l
    on o.order_no = l.order_no
group by 1,2,3
