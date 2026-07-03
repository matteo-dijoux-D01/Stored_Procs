select
    p.productid as product_id,
    p.sku,
    p.productname as product_name,
    p.categoryid as category_id,
    c.categoryname as category_name,
    p.supplierid as supplier_id,
    s.suppliername as supplier_name,
    p.unitcost as unit_cost,
    p.listprice as list_price,
    p.weight_g as weight_g,
    p.status
from {{ source('retail_base', 'product') }} p
left join {{ source('retail_base', 'product_category') }} c
    on p.categoryid = c.categoryid
left join {{ source('retail_base', 'supplier') }} s
    on p.supplierid = s.supplierid
