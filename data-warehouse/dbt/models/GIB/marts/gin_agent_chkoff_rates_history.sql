-- source: stg_gin_agent_chkoff_rates  pk: acr_code
SELECT
  acr_code,
  acr_agnt_agent_code,
  acr_rate,
  acr_date_from,
  acr_date_to,
  acr_rate_type,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY acr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_agent_chkoff_rates') }}
ORDER BY acr_code, valid_from
