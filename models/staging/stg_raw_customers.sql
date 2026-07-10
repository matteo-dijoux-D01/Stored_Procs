select
    row_number() over (order by coalesce(customerno, ''), firstname, lastname) as raw_customer_row_id,
    coalesce(nullif(trim(customerno), ''), 'CUST-' || row_number() over (order by coalesce(customerno, ''), firstname, lastname)) as customer_no,
    firstname as first_name,
    lastname as last_name,
    lower(trim(email)) as email,
    phone,
    upper(trim(country)) as country_raw
from {{ source('retail_feeds', 'raw_customer') }}
