-- source: stg_gin_renewed_failed  pk: rf_pol_policy_no
SELECT
  rf_pol_policy_no,
  rf_error,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rf_pol_policy_no ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_renewed_failed') }}
ORDER BY rf_pol_policy_no, valid_from
