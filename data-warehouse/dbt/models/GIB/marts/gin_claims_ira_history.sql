-- source: stg_gin_claims_ira  pk: ira_claim
SELECT
  ira_claim,
  ira_os,
  ira_rev,
  ira_paymt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ira_claim ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_claims_ira') }}
ORDER BY ira_claim, valid_from
