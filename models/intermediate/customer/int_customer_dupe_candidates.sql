with active_customers as (
    select *
    from {{ ref('stg_customer') }}
    where status = 'ACTIVE'
),

email_groups as (
    select
        email_key,
        min(customer_id) as target_customer_id
    from active_customers
    where email_key is not null
      and email_key <> ''
    group by 1
    having count(*) > 1
),

email_candidates as (
    select distinct
        c.customer_id as source_customer_id,
        g.target_customer_id,
        'email' as match_type
    from active_customers c
    inner join email_groups g
        on c.email_key = g.email_key
    where c.customer_id <> g.target_customer_id
),

last_name_phone_groups as (
    select
        last_name_phone_key,
        min(customer_id) as target_customer_id
    from active_customers
    where last_name_phone_key is not null
      and last_name_phone_key <> '|'
    group by 1
    having count(*) > 1
),

last_name_phone_candidates as (
    select distinct
        c.customer_id as source_customer_id,
        g.target_customer_id,
        'last_name_phone' as match_type
    from active_customers c
    inner join last_name_phone_groups g
        on c.last_name_phone_key = g.last_name_phone_key
    where c.customer_id <> g.target_customer_id
),

unioned as (
    select * from email_candidates
    union all
    select * from last_name_phone_candidates
),

deduped as (
    select distinct
        source_customer_id,
        target_customer_id,
        match_type
    from unioned
)

select *
from deduped
