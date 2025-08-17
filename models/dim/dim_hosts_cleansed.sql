-- create dim_hosts_cleansed by referencing src_hosts model using ref
-- transforming one column: host_name.
{{ 
  config(
    materialized = 'view'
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
    NVL(host_name, 'Anonymous') AS host_name,
    is_superhost,
    created_at,
    updated_at
FROM 
    src_hosts