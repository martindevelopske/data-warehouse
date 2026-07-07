-- source: stg_gin_tax_rates  pk: taxr_code
SELECT
  taxr_code,
  taxr_amount,
  taxr_rate,
  taxr_wef,
  taxr_wet,
  taxr_scl_code,
  taxr_range_from,
  taxr_range_to,
  taxr_cal_mode,
  taxr_min_amt,
  taxr_round_nxt,
  taxr_trnt_code,
  taxr_tl_lvl_code,
  taxr_rate_desc,
  taxr_division_factor,
  taxr_rate_type,
  taxr_application_lvl,
  taxr_bind_code,
  taxr_application_area,
  taxr_trans_code,
  taxr_rate_category,
  taxr_transaction_type,
  taxr_risk_pol_level,
  taxr_multiplier_applicable,
  taxr_tax_type,
  taxr_organization_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY taxr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_tax_rates') }}
ORDER BY taxr_code, valid_from
