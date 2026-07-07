-- source: stg_gin_ear_risk_sch  pk: gear_code
SELECT
  gear_code,
  gear_ipu_code,
  gear_risk,
  gear_limits_indemnity,
  gear_deductibles,
  gear_deductibles_yn,
  gear_itemno,
  gear_qr_code,
  gear_qsr_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY gear_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ear_risk_sch') }}
ORDER BY gear_code, valid_from
