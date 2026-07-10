with seeded_rates as (
    select * from {{ ref('stg_ref_fxrate') }}
),
raw_rates as (
    select * from {{ ref('stg_raw_fx_rates') }}
),
combined as (
    select from_currency, to_currency, rate_date, rate, 'seeded' as rate_source from seeded_rates
    union all
    select from_currency, to_currency, rate_date, rate, 'raw_feed' as rate_source from raw_rates
),
deduped as (
    select *
    from combined
    qualify row_number() over (
        partition by from_currency, to_currency, rate_date
        order by case when rate_source = 'raw_feed' then 1 else 2 end
    ) = 1
)
select *
from deduped
