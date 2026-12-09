with source as (
select * from {{source('tpch','lineitem')}}
),
renamed as (
    select
    l_orderkey as order_key,
    l_partkey as part_key,
    l_linenumber as line_number,
    l_quantity as quantity,
    l_extendedprice as extended_price,
    l_discount as discount_pct,
    l_returnflag as returnflag,
    l_linestatus as line_status,
    l_shipdate as ship_date,
    l_receiptdate as receipt_date,
    l_commitdate as commit_date,
    l_shipinstruct as ship_instruction,
    l_shipmode as ship_mode,
    round(l_extendedprice*(1-l_discount),2) as net_revenue,
    datediff('day',l_commitdate,l_receiptdate) as day_late

from source
)

select * from renamed 