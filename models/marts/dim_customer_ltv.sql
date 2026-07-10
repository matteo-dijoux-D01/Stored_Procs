with orders as (
    select * from {{ ref('fct_orders') }}
),
fx_rates as (
    select * from {{ ref('int_fx_rates_enriched') }}
),
orders_usd as (
    select
        o.*,
        case
            when o.currency_code = 'USD' then o.net_revenue
            else round(o.net_revenue * coalesce(fx.rate, inv_fx.rate, 1), 4)
        end as net_revenue_usd
    from orders o
    left join fx_rates fx
        on o.currency_code = fx.from_currency
       and fx.to_currency = 'USD'
       and o.order_date = fx.rate_date
    left join fx_rates inv_fx
        on o.currency_code = inv_fx.to_currency
       and inv_fx.from_currency = 'USD'
       and o.order_date = inv_fx.rate_date
),
agg as (
    select
        customer_id,
        min(order_date) as first_order_date,
        max(order_date) as last_order_date,
        count(*) as order_count,
        round(sum(net_revenue_usd), 4) as total_net_spend,
        round(avg(net_revenue_usd), 4) as avg_order_value
    from orders_usd
    group by 1
)
select
    customer_id,
    first_order_date,
    last_order_date,
    order_count,
    total_net_spend,
    avg_order_value,
    round(total_net_spend * iff(datediff('day', last_order_date, current_date()) > 365, 0.5, 1.0), 2) as ltv_score,
    case
        when total_net_spend >= 12000 then 'VIP'
        when datediff('day', last_order_date, current_date()) > 365 then 'LAPSED'
        when order_count = 1 then 'NEW'
        else 'REGULAR'
    end as segment
from agg
