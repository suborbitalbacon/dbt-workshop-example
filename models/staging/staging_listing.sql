{{ config(
    materialized='table',
    table_type='iceberg',
    format='parquet'
)}}


with source as (

    select * from {{ source('raw_data', 'raw_listing') }}

)


select
    cast(listid as integer) as listid,
    cast(sellerid as integer) as sellerid,
    cast(eventid as integer) as eventid,
    cast(dateid as integer) as dateid,
    cast(numtickets as integer) as numtickets,
    cast(priceperticket as decimal(8,2)) as priceperticket,
    cast(totalprice as decimal(8,2)) as totalprice,
    cast(listtime as timestamp(6)) as listtime,
    cast(CURRENT_TIMESTAMP as timestamp(6)) as etl_load_timestamp
from source
