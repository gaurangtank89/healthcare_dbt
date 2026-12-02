{{ config(materialized='view') }}

select
    patient_id,
    state,
    valid_from
from {{ source('healthcare_silver', 'patient_versions') }}

qualify row_number() over (
    partition by patient_id
    order by valid_from desc,
             priority_value desc,
             event_id desc
) = 1

