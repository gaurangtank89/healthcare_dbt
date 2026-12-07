{{ config(materialized='table') }}

select
    c.claim_id,
    c.patient_id,
    c.amount,
    c.claim_date,
    c.drug_code,
    c.status,
    upper(p.state) as current_patient_state
from {{ ref('stg_claims') }} c
left join {{ ref('stg_patients') }} p
    on c.patient_id = p.patient_id