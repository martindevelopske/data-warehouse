-- source: stg_hte_gin_tax_rates  pk: rn_
SELECT
  rn_,
  taxr_amount,
  taxr_code,
  taxr_division_factor,
  taxr_min_amt,
  taxr_organization_code,
  taxr_range_from,
  taxr_range_to,
  taxr_round_nxt,
  taxr_scl_code,
  taxr_wef,
  taxr_wet,
  taxr_rate,
  taxr_application_lvl,
  taxr_cal_mode,
  taxr_multiplier_applicable,
  taxr_rate_desc,
  taxr_rate_type,
  taxr_risk_pol_level,
  taxr_tax_type,
  taxr_tl_lvl_code,
  taxr_trnt_code,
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
FROM {{ ref('stg_hte_gin_tax_rates') }}
ORDER BY rn_, valid_from
