-- source: stg_gin_agent_budget  pk: ab_code
SELECT
  ab_code,
  ab_scl_code,
  ab_acpr_code,
  ab_agnt_agent_code,
  ab_uwyr,
  ab_brn_code,
  ab_amt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ab_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_agent_budget') }}
ORDER BY ab_code, valid_from
