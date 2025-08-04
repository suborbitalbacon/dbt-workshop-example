{{ config(
    materialized='table',
    table_type='iceberg',
    format='parquet'
)}}


with store_source as (

    select * from {{ source('raw_data', 'raw_store_sales') }}

)

select
    cast(salesid as integer) as salesid,
    'store' as salestype,
    cast(listid as integer) as listid,
    cast(sellerid as integer) as sellerid,
    cast(buyerid as integer) as buyerid,
    cast(eventid as integer) as eventid,
    cast(dateid as integer) as dateid,
    cast(qtysold as integer) as qtysold,
    cast(pricepaid as decimal(8,2)) as pricepaid,
    cast(commission as decimal(8,2)) as commission,
    cast(saletime as timestamp(6)) as saletime,
    cast(CURRENT_TIMESTAMP as timestamp(6)) as etl_load_timestamp

from store_source

