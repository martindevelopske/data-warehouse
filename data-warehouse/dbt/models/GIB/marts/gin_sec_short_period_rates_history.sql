-- source: stg_gin_sec_short_period_rates  pk: secspr_code
SELECT
  secspr_code,
  secspr_prd_not_exceeding,
  secspr_annual_prem_rate,
  secspr_rate_div_factor,
  secspr_prd_from,
  secspr_wef,
  secspr_wet,
  secspr_sec_sect_code,
  secspr_sec_scl_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY secspr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_sec_short_period_rates') }}
ORDER BY secspr_code, valid_from
