{{ config(
    materialized='table',
    table_type='iceberg',
    format='parquet'
)}}

select
    extract(year from a.saletime) as year,
    extract(quarter from a.saletime) as quarter,
    b.eventname,
    count(a.salesid) as sales_made,
    sum(a.pricepaid) as sales_revenue,
    sum(a.commission) as staff_commission,
    sum(a.commission) / sum(a.pricepaid) as commission_pcnt
from {{ref('staging_store_sales')}} a
left join {{ref('staging_event')}} b on a.eventid = b.eventid
group by
    extract(year from a.saletime),
    extract(quarter from a.saletime),
    b.eventname
order by
    extract(year from a.saletime),
    extract(quarter from a.saletime),
    b.eventname