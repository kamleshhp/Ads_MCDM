{{ config(
    materialized='table'
) }}

with base as (

    select
        source,
        ad_id,
        campaign_id,
        impressions,
        clicks,
        spend,
        date
    from {{ ref('int_paid_ads') }}

)

select
    date,
    source,
    campaign_id,
    ad_id,

    -- core metrics
    coalesce(impressions, 0) as impressions,
    coalesce(clicks, 0) as clicks,
    coalesce(spend, 0) as spend,

    -- normalize other metrics (if not available, keep 0)
    0 as add_to_cart,
    0 as comments,
    0 as engagements,
    0 as installs,
    0 as likes,
    0 as link_clicks,
    0 as post_click_conversions

from base