-- source: stg_gin_risk_profile_risks  pk: rprofr_code
SELECT
  rprofr_code,
  rprofr_rprofd_code,
  rprofr_rskrg_code,
  rprofr_band_range_from,
  rprofr_band_range_to,
  rprofr_tran_type,
  rprofr_rskrg_ipu_id,
  rprofr_rskrg_ipu_property_id,
  rprofr_rskrg_risk_cover_from,
  rprofr_rskrg_risk_cover_to,
  rprofr_rskrg_uw_yr,
  rprofr_net_si,
  rprofr_grs_si,
  rprofr_prem,
  rprofr_comp_net_ret,
  rprofr_pol_policy_no,
  rprofr_pol_ren_endos_no,
  rprofr_fstsup_prem,
  rprofr_fstsupsi,
  rprofr_secsup_prem,
  rprofr_secsupsi,
  rprofr_mand_prem,
  rprofr_mandsi,
  rprofr_qs_prem,
  rprofr_qssi,
  rprofr_facre_prem,
  rprofr_facresi,
  rprofr_cur_code,
  rprofr_cur_symbol,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY rprofr_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_risk_profile_risks') }}
ORDER BY rprofr_code, valid_from
