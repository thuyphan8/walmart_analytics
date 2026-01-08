select
  store_id::number as store_id,
  store_type::string as store_type,
  store_size::number as store_size
from {{ source('walmart_raw', 'STORE_RAW') }}
