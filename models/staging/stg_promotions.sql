select
    promotionid as promotion_id,
    promocode as promo_code,
    description,
    upper(promotype) as promo_type,
    discountpct as discount_pct,
    discountamt as discount_amt,
    minspend as min_spend,
    categoryid as category_id,
    effectivefrom as effective_from,
    effectiveto as effective_to,
    maxredemptions as max_redemptions,
    isactive as is_active
from {{ source('retail_base', 'promotion') }}
