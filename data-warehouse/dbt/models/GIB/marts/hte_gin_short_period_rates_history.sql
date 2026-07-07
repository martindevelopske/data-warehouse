-- source: stg_hte_gin_short_period_rates  pk: rn_
SELECT
  rn_,
  spr_code,
  spr_organization_code,
  spr_prd_from,
  spr_prd_not_exceeding,
  spr_rate_div_factor,
  spr_wef,
  spr_wet,
  spr_annual_prem_rate,
  spr_version,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rn_ ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_hte_gin_short_period_rates') }}
ORDER BY rn_, valid_from
