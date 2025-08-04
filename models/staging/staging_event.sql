{{ config(
    materialized='table',
    table_type='iceberg',
    format='parquet'
)}}

with source as (

    select * from {{ source('raw_data','raw_event') }}

)

select
    cast(eventid as integer) as eventid,
    cast(venueid as integer) as venueid,
    cast(catid as integer) as catid,
    cast(dateid as integer) as dateid,
    cast(eventname as varchar(200)) as eventname,
    cast(starttime as timestamp(6)) as starttime,
    cast(CURRENT_TIMESTAMP as timestamp(6)) as etl_load_timestamp
from source