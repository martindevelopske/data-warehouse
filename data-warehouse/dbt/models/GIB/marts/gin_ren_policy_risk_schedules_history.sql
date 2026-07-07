-- source: stg_gin_ren_policy_risk_schedules  pk: polrs_code
SELECT
  polrs_code,
  polrs_ipu_code,
  polrs_pol_batch_no,
  polrs_schedule,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY polrs_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_ren_policy_risk_schedules') }}
ORDER BY polrs_code, valid_from
