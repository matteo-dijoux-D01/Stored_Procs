with source_customer as (
    select *
    from {{ ref('customer') }}
),

renamed as (
    select
        customerid as customer_id,
        email,
        lastname as last_name,
        phone,
        status
    from source_customer
),

normalized as (
    select
        customer_id,
        email,
        last_name,
        phone,
        status,
        lower(trim(email)) as email_key,
        lower(trim(last_name)) || '|' || coalesce(phone, '') as last_name_phone_key
    from renamed
)

select *
from normalized

