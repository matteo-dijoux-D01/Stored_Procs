select
    external_order_ref as order_no,
    customer_id,
    order_date,
    product_id,
    product_name,
    category_id,
    category_name,
    supplier_id,
    qty,
    unit_price,
    unit_cost,
    currency_code,
    promo_code,
    promotion_id,
    gross_line_amount,
    line_discount,
    net_line_amount
from {{ ref('int_promoted_order_lines') }}
