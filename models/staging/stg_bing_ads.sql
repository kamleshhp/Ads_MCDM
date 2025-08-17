select
    ad_id,
    adset_id,
    campaign_id,
    channel,
    clicks,
    imps       as impressions,
    spend,
    revenue,
    conv       as conversions,
    date
from {{ ref('src_ads_bing_all_data') }}