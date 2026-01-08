{{ config(materialized='table') }}

select
  store_id,
  dept_id,
  date_id,
  store_weekly_sales,
  store_temperature,
  markdown_type,
  markdown_sales
from {{ ref('walmart_fact_table') }}
unpivot include nulls (
  markdown_sales for markdown_type in (
    markdown1,
    markdown2,
    markdown3,
    markdown4,
    markdown5
  )
) as u


