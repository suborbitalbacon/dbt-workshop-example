{{
    config(
        materialized='table',
        table_type='iceberg',
        format='parquet'
    )
}}

WITH sales AS (
    SELECT * FROM {{ ref('staging_store_sales') }}  
),
listings AS (
    SELECT * FROM {{ ref('staging_listing') }}
),
events AS (
    SELECT * FROM {{ ref('staging_event') }}   
),
venues AS (
    SELECT * FROM {{ ref('staging_venue') }}  
),
categories AS (
    SELECT * FROM {{ ref('staging_category') }} 
),
dates AS (
    SELECT * FROM {{ ref('staging_date') }} 
),
users AS (
    SELECT * FROM {{ ref('staging_users') }}  
),

joined_data AS (
SELECT 
    /* Sales Facts */
    s.salesid,
    s.salestype,
    s.qtysold,
    s.pricepaid,
    s.commission,
    s.saletime,
    
    /* Event Dimensions */
    e.eventid,
    e.eventname,
    e.starttime AS event_start_time,
    
    /* Category Dimensions */
    c.catid,
    c.catgroup,
    c.catname,
    c.catdesc,
    
    /* Venue Dimensions */
    v.venueid,
    v.venuename,
    v.venuecity,
    v.venuestate,
    
    /* Date Dimensions */
    d.caldate,
    d.day,
    d.week,
    d.month,
    d.qtr,
    d.year,
    d.holiday,
    
    /* Seller Dimensions */
    seller.userid AS seller_id,
    seller.username AS seller_username,
    seller.city AS seller_city,
    seller.state AS seller_state,
    
    /* Buyer Dimensions */
    buyer.userid AS buyer_id,
    buyer.username AS buyer_username,
    buyer.city AS buyer_city,
    buyer.state AS buyer_state,
    
    /* Listing Details */
    l.numtickets,
    l.priceperticket,
    l.totalprice,
    l.listtime,
    
    cast(CURRENT_TIMESTAMP as timestamp(6)) AS fact_etl_timestamp

FROM sales s
JOIN listings l ON s.listid = l.listid
JOIN events e ON l.eventid = e.eventid
JOIN venues v ON e.venueid = v.venueid
JOIN categories c ON e.catid = c.catid
JOIN dates d ON s.dateid = d.dateid
JOIN users seller ON s.sellerid = seller.userid
JOIN users buyer ON s.buyerid = buyer.userid
),

deduplicated_data AS (
    -- This CTE adds a row number partitioned by salesid
    SELECT
        *,
        ROW_NUMBER() OVER(PARTITION BY salesid ORDER BY saletime DESC) as rn 
        -- This assigns rank 1 to the latest record for each salesid based on saletime.
        -- Adjust the ORDER BY if another criterion is needed (e.g., listtime DESC)
    FROM joined_data
)

-- Final SELECT statement chooses only the first-ranked row for each salesid
SELECT
    salesid,
    salestype,
    qtysold,
    pricepaid,
    commission,
    saletime,
    eventid,
    eventname,
    event_start_time,
    catid,
    catgroup,
    catname,
    catdesc,
    venueid,
    venuename,
    venuecity,
    venuestate,
    caldate,
    day,
    week,
    month,
    qtr,
    year,
    holiday,
    seller_id,
    seller_username,
    seller_city,
    seller_state,
    buyer_id,
    buyer_username,
    buyer_city,
    buyer_state,
    numtickets,
    priceperticket,
    totalprice,
    listtime,
    fact_etl_timestamp
FROM deduplicated_data
WHERE rn = 1