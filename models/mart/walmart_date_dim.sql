{{ config(materialized='incremental', incremental_strategy='merge', unique_key='date_id') }}

with d as (
  select distinct
    to_number(to_char(dep.store_date, 'YYYYMMDD')) as date_id,
    dep.store_date as date,
    -- prefer sales table holiday flag; if null, fallback to fact flag
    coalesce(dep.isholiday, f.isholiday, false) as isholiday
  from {{ ref('stg_department') }} dep
  left join {{ ref('stg_fact') }} f
    on dep.store_id = f.store_id and dep.store_date = f.store_date
)

select
  date_id,
  date,
  isholiday,
  current_timestamp() as insert_date,
  current_timestamp() as update_date
from d
