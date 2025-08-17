select
    ad_id,
    adset_id,
    campaign_id,
    channel,
    clicks,
    impressions,
    spend,
    purchase         as conversions,
    purchase_value   as revenue,
    date
from {{ ref('src_ads_creative_facebook_all_data') }}