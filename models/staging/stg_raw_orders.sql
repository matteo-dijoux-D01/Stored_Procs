select
    externalorderref as external_order_ref,
    customerno as customer_no,
    try_to_date(orderdatetext::varchar) as order_date,
    sku,
    try_to_number(qty::varchar) as qty,
    try_to_decimal(unitpricetext::varchar, 18, 4) as unit_price,
    promocode as promo_code,
    upper(currencycode) as currency_code,
    sourcesystem as source_system
from {{ source('retail_feeds', 'raw_order') }}

