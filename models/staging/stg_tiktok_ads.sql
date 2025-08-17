select
    ad_id,
    adgroup_id,
    campaign_id,
    channel,
    clicks,
    impressions,
    spend,
    conversions,
    purchase       as purchases,
    video_views,
    date
from {{ ref('src_ads_tiktok_ads_all_data') }}