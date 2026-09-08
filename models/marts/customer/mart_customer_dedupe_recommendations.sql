with candidates as (
    select *
    from {{ ref('int_customer_dupe_candidates') }}
),

customers as (
    select *
    from {{ ref('stg_customer') }}
),

joined as (
    select
        c.source_customer_id,
        c.target_customer_id,
        c.match_type,
        src.email as source_email,
        src.last_name as source_last_name,
        src.phone as source_phone,
        src.status as source_status,
        tgt.email as target_email,
        tgt.last_name as target_last_name,
        tgt.phone as target_phone,
        tgt.status as target_status
    from candidates c
    inner join customers src
        on c.source_customer_id = src.customer_id
    inner join customers tgt
        on c.target_customer_id = tgt.customer_id
)

select *
from joined
