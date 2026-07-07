-- source: stg_gin_bodily_damages  pk: bd_hospital
SELECT
  bd_hospital,
  bd_hosp_add,
  bd_doctor,
  bd_apparent_injuries,
  bd_doctor_remarks,
  bd_reg_clmt_code,
  bd_cmb_claim_no,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY bd_hospital ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_bodily_damages') }}
ORDER BY bd_hospital, valid_from
