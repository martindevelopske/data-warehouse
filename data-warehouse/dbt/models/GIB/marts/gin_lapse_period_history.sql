-- source: stg_gin_lapse_period  pk: lp_scl_code
SELECT
  lp_scl_code,
  lp_nof_days,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY lp_scl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_lapse_period') }}
ORDER BY lp_scl_code, valid_from
