{{
  config(
    materialized = 'view',
    on_schema_change='fail'
    )
}}
WITH src_hosts AS (
  SELECT
    *
  FROM
    {{ ref('src_hosts') }}
)
SELECT
    host_id,
    NVL(host_name, 'Anonymos') as host_name,
    is_superhost,
    created_at,
    updated_at
FROM src_hosts