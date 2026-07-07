-- source: stg_gin_monthly_penalty_factors  pk: mpf_pf_code
SELECT
  mpf_pf_code,
  mpf_pf_sht_desc,
  mpf_period,
  mpf_rate,
  mpf_agnt_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY mpf_pf_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_monthly_penalty_factors') }}
ORDER BY mpf_pf_code, valid_from
