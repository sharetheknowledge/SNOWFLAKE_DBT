

WITH BIKE AS (

    select
    START_STATIO_ID as STATION_ID,
    START_STATION_NAME as STATION_NAME,
    START_LAT as STATION_LAT ,
    START_LNG as START_STATION_LNG
    from {{ ref('stg_bike') }}
    where started_at !='started_at'
)

select
*
from BIKE