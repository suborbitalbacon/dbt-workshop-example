{{ config(
    materialized='table',
    table_type='iceberg',
    format='parquet'
)}}


with source as (

    select * from {{ source('raw_data', 'raw_users') }}

)

select
    cast(userid as integer) as userid,
    cast(username as varchar(8)) as username,
    cast(firstname as varchar(30)) as firstname,
    cast(lastname as varchar(30)) as lastname,
    cast(city as varchar(30)) as city,
    cast(state as varchar(2)) as state,
    cast(email as varchar(100)) as email,
    cast(phone as varchar(14)) as phone,
    cast(likesports as boolean) as likesports,
    cast(liketheatre as boolean) as liketheatre,
    cast(likeconcerts as boolean) as likeconcerts,
    cast(likejazz as boolean) as likejazz,
    cast(likeclassical as boolean) as likeclassical,
    cast(likeopera as boolean) as likeopera,
    cast(likerock as boolean) as likerock,
    cast(likevegas as boolean) as likevegas,
    cast(likebroadway as boolean) as likebroadway,
    cast(likemusicals as boolean) as likemusicals,
    cast(CURRENT_TIMESTAMP as timestamp(6)) as etl_load_timestamp
from source


