-- source: stg_gin_tax_rates_audit  pk: ataxr_code
SELECT
  ataxr_code,
  ataxr_amount_old,
  ataxr_amount_new,
  ataxr_rate_old,
  ataxr_rate_new,
  ataxr_wef_old,
  ataxr_wef_new,
  ataxr_wet_old,
  ataxr_wet_new,
  ataxr_scl_code_old,
  ataxr_scl_code_new,
  ataxr_range_from_old,
  ataxr_range_from_new,
  ataxr_range_to_old,
  ataxr_range_to_new,
  ataxr_cal_mode_old,
  ataxr_cal_mode_new,
  ataxr_min_amt_old,
  ataxr_min_amt_new,
  ataxr_round_nxt_old,
  ataxr_round_nxt_new,
  ataxr_trnt_code_old,
  ataxr_trnt_code_new,
  ataxr_tl_lvl_code_old,
  ataxr_tl_lvl_code_new,
  ataxr_rate_desc_old,
  ataxr_rate_desc_new,
  ataxr_division_factor_old,
  ataxr_division_factor_new,
  ataxr_rate_type_old,
  ataxr_rate_type_new,
  ataxr_application_lvl_old,
  ataxr_application_lvl_new,
  ataxr_bind_code_old,
  ataxr_bind_code_new,
  ataxr_application_area_old,
  ataxr_application_area_new,
  ataxr_trans_code_old,
  ataxr_trans_code_new,
  ataxr_rate_category_old,
  ataxr_rate_category_new,
  ataxr_transaction_type_old,
  ataxr_transaction_type_new,
  ataxr_changed_date,
  ataxr_changed_by,
  ataxr_action_done,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ataxr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_tax_rates_audit') }}
ORDER BY ataxr_code, valid_from
