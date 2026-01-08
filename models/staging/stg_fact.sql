select
  store_id::number        as store_id,
  store_date::date        as store_date,

  try_to_number(nullif(nullif(nullif(upper(trim(store_temperature)), 'NA'), 'N/A'), ''), 10, 2) as store_temperature,
  try_to_number(nullif(nullif(nullif(upper(trim(fuel_price)),       'NA'), 'N/A'), ''), 10, 2) as fuel_price,
  try_to_number(nullif(nullif(nullif(upper(trim(unemployment)),     'NA'), 'N/A'), ''), 10, 2) as unemployment,
  try_to_number(nullif(nullif(nullif(upper(trim(cpi)),             'NA'), 'N/A'), ''), 10, 2) as cpi,

  try_to_number(nullif(nullif(nullif(upper(trim(markdown1)), 'NA'), 'N/A'), ''), 18, 2) as markdown1,
  try_to_number(nullif(nullif(nullif(upper(trim(markdown2)), 'NA'), 'N/A'), ''), 18, 2) as markdown2,
  try_to_number(nullif(nullif(nullif(upper(trim(markdown3)), 'NA'), 'N/A'), ''), 18, 2) as markdown3,
  try_to_number(nullif(nullif(nullif(upper(trim(markdown4)), 'NA'), 'N/A'), ''), 18, 2) as markdown4,
  try_to_number(nullif(nullif(nullif(upper(trim(markdown5)), 'NA'), 'N/A'), ''), 18, 2) as markdown5,
  case
  when upper(isholiday) in ('TRUE','T','Y','YES','1') then true
  when upper(isholiday) in ('FALSE','F','N','NO','0') then false
  else null
end as isholiday
from {{ source('walmart_raw', 'FACT_RAW') }}
