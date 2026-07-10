select
    external_order_ref,
    customer_no,
    sku,
    order_date,
    currency_code,
    source_system,
    reject_reason
from {{ ref('int_order_lines_enriched') }}
where reject_reason is not null
