{{ config(materialized='table') }}

select
    store_id,
    dept_id,
    date_id,
    store_weekly_sales,
    fuel_price,
    store_temperature,
    unemployment,
    cpi,
    markdown1,
    markdown2,
    markdown3,
    markdown4,
    markdown5,
    dbt_valid_from as insert_date,
    current_timestamp() as update_date,
    dbt_valid_from as vrsn_start_date,
    coalesce(dbt_valid_to, to_timestamp_ntz('9999-12-31')) as vrsn_end_date
from {{ ref('walmart_fact_snapshot') }}
