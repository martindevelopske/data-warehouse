-- source: stg_gin_short_period_rates  pk: spr_prd_not_exceeding
SELECT
  spr_prd_not_exceeding,
  spr_annual_prem_rate,
  spr_rate_div_factor,
  spr_prd_from,
  spr_wef,
  spr_wet,
  spr_code,
  spr_approx_days,
  spr_annual_period,
  spr_covt_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY spr_prd_not_exceeding ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_short_period_rates') }}
ORDER BY spr_prd_not_exceeding, valid_from
