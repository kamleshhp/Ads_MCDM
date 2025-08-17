select 
    'bing' as source,
    ad_id,
    campaign_id,
    impressions,   -- fixed (was imps earlier)
    clicks,
    spend,
    date
from {{ ref('stg_bing_ads') }}

union all

select 
    'facebook' as source,
    ad_id,
    campaign_id,
    impressions,
    clicks,
    spend,
    date
from {{ ref('stg_facebook_ads') }}

union all

select 
    'tiktok' as source,
    ad_id,
    campaign_id,
    impressions,
    clicks,
    spend,
    date
from {{ ref('stg_tiktok_ads') }}

union all

select 
    'twitter' as source,
    null as ad_id,  -- twitter table doesn't have ad_id
    campaign_id,
    impressions,
    clicks,
    spend,
    date
from {{ ref('stg_twitter_ads') }}