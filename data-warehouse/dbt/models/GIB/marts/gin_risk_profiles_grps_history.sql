-- source: stg_gin_risk_profiles_grps  pk: rpgs_from
SELECT
  rpgs_from,
  rpgs_to,
  rpgs_no_risks,
  rpgs_si,
  rpgs_premium,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rpgs_from ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_risk_profiles_grps') }}
ORDER BY rpgs_from, valid_from
