select
    campaign_id,
    channel,
    clicks,
    impressions,
    spend,
    engagements,
    video_total_views,
    date
from {{ ref('src_promoted_tweets_twitter_all_data') }}