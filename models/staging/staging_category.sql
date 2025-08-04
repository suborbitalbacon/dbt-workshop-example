{{ config(
    materialized='table',
    table_type='iceberg',
    format='parquet',
    write_compression='snappy',
    partitioned_by=['year(etl_load_timestamp)']
)}}

with source as (

    select * from {{ source('raw_data','raw_category') }}

)
select
CAST(catid AS INTEGER) AS catid,
CAST(catgroup AS VARCHAR(10)) AS catgroup,
CAST(catname AS VARCHAR(10)) AS catname,
CAST(catdesc AS VARCHAR(50)) AS catdesc,
CAST(CURRENT_TIMESTAMP AS TIMESTAMP(6)) AS etl_load_timestamp
from source