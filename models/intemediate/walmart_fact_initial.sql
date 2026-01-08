select
  dep.store_id,
  dep.dept_id,
  to_number(to_char(dep.store_date, 'YYYYMMDD')) as date_id,
  s.store_size,
  dep.store_weekly_sales,
  f.fuel_price,
  f.store_temperature,
  f.unemployment,
  f.cpi,
  f.markdown1,
  f.markdown2,
  f.markdown3,
  f.markdown4,
  f.markdown5
from {{ ref('stg_department') }} dep
left join {{ ref('stg_fact') }} f
  on dep.store_id = f.store_id
 and dep.store_date = f.store_date
left join {{ ref('stg_store') }} s
  on dep.store_id = s.store_id

