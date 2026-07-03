select
    upper(fromcurrency) as from_currency,
    upper(tocurrency) as to_currency,
    try_to_date(ratedatetext::varchar) as rate_date,
    try_to_decimal(ratetext::varchar, 18, 8) as rate
from {{ source('retail_feeds', 'raw_fxrate') }}

