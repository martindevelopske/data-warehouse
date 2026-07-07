-- source: stg_hte_gin_sub_classes  pk: rn_
SELECT
  rn_,
  scl_accomodation,
  scl_alb_required,
  scl_cert_autogen,
  scl_cla_code,
  scl_clgs_code,
  scl_declaration,
  scl_enable_schedule,
  scl_expiry_period,
  scl_mandatory,
  scl_max_declaration_pct,
  scl_max_ncd_level,
  scl_min_age_loading,
  scl_min_cubic_cap_load,
  scl_min_seat_capacity_load,
  scl_prereq_scl_code,
  scl_renewable,
  scl_rpt_param,
  scl_straight_flow,
  scl_web_show,
  scl_screen_code,
  scl_claim_prefix,
  scl_code,
  scl_policy_prefix,
  scl_wef,
  scl_wet,
  scl_clm_scr_code,
  scl_unwr_scr_code,
  scl_group,
  scl_desc,
  scl_sht_desc,
  scl_narrative,
  scl_risk_id_format,
  scl_web_scl_details,
  scl_web_detail_desc,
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
FROM {{ ref('stg_hte_gin_sub_classes') }}
ORDER BY rn_, valid_from
