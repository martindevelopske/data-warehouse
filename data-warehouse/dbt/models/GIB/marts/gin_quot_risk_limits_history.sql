-- source: stg_gin_quot_risk_limits  pk: qrl_code
SELECT
  qrl_code,
  qrl_ipu_code,
  qrl_sect_code,
  qrl_sect_sht_desc,
  qrl_limit_amt,
  qrl_prem_rate,
  qrl_prem_amt,
  qrl_qr_code,
  qrl_qr_quot_code,
  qrl_qp_pro_code,
  qrl_qp_code,
  qrl_sect_type,
  qrl_min_premium,
  qrl_rate_type,
  qrl_rate_desc,
  qrl_rate_div_factor,
  qrl_multiplier_rate,
  qrl_multiplier_div_factor,
  qrl_row_num,
  qrl_calc_group,
  qrl_compute,
  qrl_annual_prem,
  qrl_used_limit,
  qrl_desc,
  qrl_dual_basis,
  qrl_indem_prd,
  qrl_prd_type,
  qrl_indem_fstprd,
  qrl_indem_fstprd_pct,
  qrl_indem_remprd_pct,
  qrl_free_limit,
  qrl_min_prem_rate,
  qrl_max_prem_rate,
  qrl_si_limit_type,
  qrl_si_rate,
  qrl_setup_prem_rate,
  qrl_prorata_full,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY qrl_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_quot_risk_limits') }}
ORDER BY qrl_code, valid_from
