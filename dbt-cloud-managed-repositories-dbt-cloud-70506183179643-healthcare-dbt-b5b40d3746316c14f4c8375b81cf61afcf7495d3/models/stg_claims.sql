{{ config(materialized='view') }}

select
    claim_id,
    patient_id,
    amount,
    cast(event_ts as date) as claim_date,
    drug_code,
    upper(trim(status)) as status
from {{ source('healthcare_silver', 'claims_current') }}