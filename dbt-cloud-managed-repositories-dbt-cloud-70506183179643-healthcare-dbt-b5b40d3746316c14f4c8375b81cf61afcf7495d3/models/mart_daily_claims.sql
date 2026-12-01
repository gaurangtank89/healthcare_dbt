{{ config(materialized='table') }}

select
    claim_date,
    cast(count(*) as bigint) as claim_count,
    cast(sum(amount) as decimal(28,2)) as total_amount
from {{ ref('fct_claims') }}
group by claim_date