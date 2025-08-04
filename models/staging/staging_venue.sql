{{ config(
    materialized='table',
    table_type='iceberg',
    format='parquet'
)}}

with source as (

    select * from {{ source('raw_data','raw_venue') }}

)


select 
    cast(venueid as integer) as venueid,
    cast(venuename as varchar(100)) as venuename,
    cast(venuecity as varchar(30)) as venuecity,
    cast(venuestate as varchar(2)) as venuestate,
    cast(CURRENT_TIMESTAMP as timestamp(6)) as etl_load_timestamp
from source