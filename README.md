# 📊 Paid Ads Common Data Model – dbt Challenge

This repository contains the dbt project for the **Paid Ads Common Data Model Challenge**.  
It includes staging, intermediate, and marts models, along with schema definitions and project configuration.

---

## 📂 Project Structure

my_new_project/
├── dbt_project.yml
├── models/
│   ├── staging/
│   │   ├── stg_bing_ads.sql
│   │   ├── stg_facebook_ads.sql
│   │   ├── stg_tiktok_ads.sql
│   │   ├── stg_twitter_ads.sql
│   │   └── schema.yml
│   ├── intermediate/
│   │   ├── int_paid_ads.sql
│   │   └── schema.yml
│   └── marts/
│       ├── paid_ads__basic_performance.sql
│       └── schema.yml
└── README.md

---

## ⚙️ dbt_project.yml

name: 'my_new_project'
version: '1.0.0'
config-version: 2

profile: 'default'

model-paths: ["models"]
analysis-paths: ["analyses"]
test-paths: ["tests"]
seed-paths: ["seeds"]
macro-paths: ["macros"]
snapshot-paths: ["snapshots"]

target-path: "target"
clean-targets:
  - "target"
  - "dbt_packages"

seeds:
  +quote_columns: false

models:
  my_new_project:
    example:
      +materialized: table

---

## 🏗️ Staging Models

### models/staging/stg_bing_ads.sql
select
    'bing' as source,
    ad_id,
    campaign_id,
    impressions,
    clicks,
    spend,
    date
from {{ ref('src_ads_bing_all_data') }}

### models/staging/stg_facebook_ads.sql
select
    'facebook' as source,
    ad_id,
    campaign_id,
    impressions,
    clicks,
    spend,
    date
from {{ ref('src_ads_creative_facebook_all_data') }}

### models/staging/stg_tiktok_ads.sql
select
    'tiktok' as source,
    ad_id,
    campaign_id,
    impressions,
    clicks,
    spend,
    date
from {{ ref('src_ads_tiktok_ads_all_data') }}

### models/staging/stg_twitter_ads.sql
select
    'twitter' as source,
    ad_id,
    campaign_id,
    impressions,
    clicks,
    spend,
    date
from {{ ref('src_promoted_tweets_twitter_all_data') }}

---

## 🔄 Intermediate Model

### models/intermediate/int_paid_ads.sql
with bing as (
    select * from {{ ref('stg_bing_ads') }}
),
facebook as (
    select * from {{ ref('stg_facebook_ads') }}
),
tiktok as (
    select * from {{ ref('stg_tiktok_ads') }}
),
twitter as (
    select * from {{ ref('stg_twitter_ads') }}
)

select * from bing
union all
select * from facebook
union all
select * from tiktok
union all
select * from twitter

---

## 📈 Marts Model

### models/marts/paid_ads__basic_performance.sql
select
    source,
    campaign_id,
    ad_id,
    sum(impressions) as impressions,
    sum(clicks) as clicks,
    sum(spend) as spend,
    date
from {{ ref('int_paid_ads') }}
group by source, campaign_id, ad_id, date

---

## 🧾 Schema Files

### models/staging/schema.yml
version: 2

models:
  - name: stg_bing_ads
    description: "Staging model for Bing ads"
    columns:
      - name: ad_id
        tests: [not_null]
      - name: campaign_id
        tests: [not_null]

  - name: stg_facebook_ads
    description: "Staging model for Facebook ads"

  - name: stg_tiktok_ads
    description: "Staging model for TikTok ads"

  - name: stg_twitter_ads
    description: "Staging model for Twitter ads"

### models/intermediate/schema.yml
version: 2

models:
  - name: int_paid_ads
    description: "Intermediate model combining all sources"

### models/marts/schema.yml
version: 2

models:
  - name: paid_ads__basic_performance
    description: "Marts model aggregating ad performance"
    columns:
      - name: impressions
        tests: [not_null]
      - name: clicks
        tests: [not_null]
      - name: spend
        tests: [not_null]

---

## 🚀 How to Run

1. Install dependencies:
   dbt deps

2. Run staging models:
   dbt run --select staging

3. Run intermediate model:
   dbt run --select int_paid_ads

4. Run marts models:
   dbt run --select marts

5. Test:
   dbt test

---

## 📖 Theoretical Questions

### 1. How does ref() work in dbt?
- `ref('model_name')` creates a dependency between models.
- Ensures correct build order.
- Helps with environment-agnostic references (dev/prod schemas).
- Useful in modular pipelines & DAGs.

### 2. What is execution time in dbt?
- The actual time dbt takes to compile + run SQL in warehouse.
- Includes model materialization, tests, seeds, snapshots.
- Helps optimize performance & debug bottlenecks.

### 3. dbt Code Style (GitLab example)
- Modular models (staging → intermediate → marts).
- Use CTEs (`with ... as (...)`) for readability.
- Always add schema.yml with tests & descriptions.
- Keep repo structured (models/, seeds/, macros/).
- Follow GitLab analytics dbt repo pattern for maintainability.