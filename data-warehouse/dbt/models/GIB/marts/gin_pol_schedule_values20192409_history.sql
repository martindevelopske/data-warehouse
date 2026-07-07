-- source: stg_gin_pol_schedule_values20192409  pk: schpv_code
SELECT
  schpv_code,
  schpv_schv_code,
  schpv_pol_batch_no,
  schpv_value,
  schpv_narration,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY schpv_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_pol_schedule_values20192409') }}
ORDER BY schpv_code, valid_from
