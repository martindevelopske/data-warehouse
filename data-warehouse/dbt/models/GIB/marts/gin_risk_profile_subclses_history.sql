-- source: stg_gin_risk_profile_subclses  pk: rproscl_scl_code
SELECT
  rproscl_scl_code,
  rproscl_rprofm_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rproscl_scl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_risk_profile_subclses') }}
ORDER BY rproscl_scl_code, valid_from
