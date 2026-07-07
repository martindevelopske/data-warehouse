-- source: stg_gin_web_tax_rates  pk: taxr_code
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
  taxr_application_area,
  taxr_bind_code,
  taxr_apply_en,
  taxr_apply_nb,
  taxr_apply_rn,
  taxr_apply_sp,
  taxr_cur_iso3,
  taxr_use_value,
  taxr_web_show,
  taxr_trnt_desc,
  taxr_rate_category,
  taxr_trans_code,
  taxr_apply_cl,
  taxr_applicable_on,
  taxr_depends_on,
  taxr_depends_on_section,
  taxr_territorial_code,
  taxr_fetched_from_aims,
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
FROM {{ ref('stg_gin_web_tax_rates') }}
ORDER BY taxr_code, valid_from
