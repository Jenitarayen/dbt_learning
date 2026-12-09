with source as (
select * from {{source('tpch','customer')}}
),
renamed as (
    select
    c_acctbal as account_balance,
    c_address as customer_address,
    c_comment as customer_comment,
    c_custkey as customer_key,
    c_mktsegment as market_segment,
    c_name as customer_name,
    c_nationkey as nation_key,
    c_phone as phone_master
from source
)

select * from renamed 