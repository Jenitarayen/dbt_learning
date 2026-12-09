with source as (
select * from {{source('tpch','supplier')}}
),
renamed as (
    select
    s_name as supply_name,
    s_acctbal as account_balance,
    s_suppkey as supplier_key,
    s_nationkey as nation_key
   
from source
)

select * from renamed 