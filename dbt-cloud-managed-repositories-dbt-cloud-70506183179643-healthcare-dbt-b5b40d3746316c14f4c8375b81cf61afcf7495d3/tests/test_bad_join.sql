with reconciliation as (

    select claim_id, 1 as delta
    from {{ ref('stg_claims') }}

    union all

    select claim_id, -1 as delta
    from {{ ref('fct_claims') }}

)

select claim_id
from reconciliation
group by claim_id
having sum(delta) <> 0