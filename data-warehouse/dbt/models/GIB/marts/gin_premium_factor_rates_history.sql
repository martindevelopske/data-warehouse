-- source: stg_gin_premium_factor_rates  pk: pfr_code
SELECT
  pfr_code,
  pfr_scl_code,
  pfr_sect_code,
  pfr_sect_sht_desc,
  pfr_bind_code,
  pfr_prf_code,
  pfr_rate,
  pfr_wef,
  pfr_wet,
  pfr_range_from,
  pfr_range_to,
  pfr_rate_desc,
  pfr_division_factor,
  pfr_rate_type,
  pfr_prem_minimum_amt,
  pfr_terr_code,
  pfr_prorated_full,
  pfr_prem_endos_minimum_amt,
  pfr_ncd_level,
  pfr_multiplier_rate,
  pfr_multplier_div_fact,
  pfr_section_type,
  pfr_max_rate,
  pfr_min_rate,
  pfr_free_limit,
  pfr_ep_applicable,
  pfr_si_limit,
  pfr_si_limit_type,
  pfr_si_rate,
  pfr_grp_code,
  pfr_cur_code,
  pfr_rate_freq_type,
  pfr_sec_mandatory,
  pfr_ncd_applicable,
  pfr_db_code,
  pfr_cashback_appl,
  pfr_cashback_level,
  pfr_sspf_code,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY pfr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_premium_factor_rates') }}
ORDER BY pfr_code, valid_from
