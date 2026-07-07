-- source: stg_gin_claims_os  pk: os_claim
SELECT
  os_claim,
  os_os,
  os_rev,
  os_paymt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY os_claim ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_claims_os') }}
ORDER BY os_claim, valid_from
