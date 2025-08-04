{{ config(
    materialized='table',
    table_type='iceberg',
    format='parquet'
)}}

with source as (

    select * from {{ source('raw_data','raw_date') }}

)

select
    cast(dateid as integer) as dateid,
    cast(caldate as date) as caldate,
    cast(day as varchar(3)) as day,
    cast(week as integer) as week,
    cast(month as varchar(5)) as month,
    cast(qtr as varchar(5)) as qtr,
    cast(year as integer) as year,
    cast(holiday as boolean) as holiday,
    cast(CURRENT_TIMESTAMP as timestamp(6)) as etl_load_timestamp
from source
