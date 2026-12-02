{{ config(materialized='view') }}

select
    patient_id,
    state,
    valid_from
from {{ source('healthcare_silver', 'patient_versions') }}

