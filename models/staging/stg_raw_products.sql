select
    trim(sku) as sku,
    productname as product_name,
    trim(categoryname) as category_name,
    trim(suppliername) as supplier_name,
    try_to_decimal(unitcost::varchar, 18, 4) as unit_cost,
    try_to_decimal(listprice::varchar, 18, 4) as list_price
from {{ source('retail_feeds', 'raw_product') }}

