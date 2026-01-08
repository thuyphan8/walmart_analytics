{{ config(materialized='incremental', incremental_strategy='merge', unique_key=['store_id','dept_id']) }}

with base as (
  select distinct
    dep.store_id,
    dep.dept_id,
    s.store_type,
    s.store_size
  from {{ ref('stg_department') }} dep
  left join {{ ref('stg_store') }} s
    on dep.store_id = s.store_id
)

select
  store_id,
  dept_id,
  store_type,
  store_size,
  current_timestamp() as insert_date,
  current_timestamp() as update_date
from base
