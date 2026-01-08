{% snapshot walmart_fact_snapshot %}
{{
  config(
    target_schema=target.schema,
    unique_key="store_id || '-' || dept_id || '-' || date_id",
    strategy='check',
    check_cols=[
      'store_size',
      'store_weekly_sales',
      'fuel_price',
      'store_temperature',
      'unemployment',
      'cpi',
      'markdown1','markdown2','markdown3','markdown4','markdown5'
    ]
  )
}}
select * from {{ ref('walmart_fact_initial') }}
{% endsnapshot %}
