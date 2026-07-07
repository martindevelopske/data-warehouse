-- source: stg_gin_premium_rates  pk: prr_code
SELECT
  prr_code,
  prr_sect_code,
  prr_sect_sht_desc,
  prr_rate,
  prr_wef,
  prr_wet,
  prr_scl_code,
  prr_bind_code,
  prr_range_from,
  prr_range_to,
  prr_rate_desc,
  prr_division_factor,
  prr_rate_type,
  prr_prem_minimum_amt,
  prr_terr_code,
  prr_prorated_full,
  prr_prem_endos_minimum_amt,
  prr_ncd_level,
  prr_multiplier_rate,
  prr_multplier_div_fact,
  prr_section_type,
  prr_max_rate,
  prr_min_rate,
  prr_free_limit,
  prr_ep_applicable,
  prr_si_limit,
  prr_si_limit_type,
  prr_si_rate,
  prr_grp_code,
  prr_cur_code,
  prr_rate_freq_type,
  prr_sec_mandatory,
  prr_ncd_applicable,
  prr_db_code,
  prr_cashback_appl,
  prr_cashback_level,
  prr_type,
  prr_ssprm_code,
  prr_is_editable,
  prr_sect_web_desc,
  prr_agn_name,
  prr_range_type,
  prr_limit_amt,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY prr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_premium_rates') }}
ORDER BY prr_code, valid_from
