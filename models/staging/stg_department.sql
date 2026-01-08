select
  store_id::number as store_id,
  dept_id::number as dept_id,
  store_date::date as store_date,
  weekly_sales::float as store_weekly_sales,
  case
  when upper(isholiday) in ('TRUE','T','Y','YES','1') then true
  when upper(isholiday) in ('FALSE','F','N','NO','0') then false
  else null
end as isholiday
from {{ source('walmart_raw', 'DEPARTMENT_RAW') }}
