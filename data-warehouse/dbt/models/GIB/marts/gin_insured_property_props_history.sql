-- source: stg_gin_insured_property_props  pk: ipp_code
SELECT
  ipp_code,
  ipp_alp_proposal_no,
  ipp_property_id,
  ipp_item_desc,
  ipp_qty,
  ipp_value,
  ipp_wef,
  ipp_wet,
  ipp_inp_code,
  ipp_cover_type,
  ipp_checked,
  ipp_earth_quake_cover,
  ipp_quz_code,
  ipp_quz_sht_desc,
  ipp_location,
  ipp_ncd_status,
  ipp_sec_sect_code,
  ipp_sect_sht_desc,
  ipp_sec_scl_code,
  ipp_itl,
  ipp_earth_quake_prem,
  ipp_net_premium,
  ipp_related_ipp_code,
  ipp_bp,
  ipp_gp,
  ipp_fp,
  ipp_fap,
  ipp_prorata,
  ipu_risk_reinsured,
  ipp_ncl_level,
  ipp_id,
  ipp_bind_code,
  ipp_prereq_ipp_code,
  ipp_commission,
  ipp_comm_endos_diff_amt,
  ipp_clp_code,
  ipp_excess_rate,
  ipp_excess_type,
  ipp_excess_rate_type,
  ipp_excess_min,
  ipp_excess_max,
  ipp_escalation_rate,
  is_deleted,
  changed_at AS valid_from,
  COALESCE(
    nullIf(
      leadInFrame(changed_at) OVER (
        PARTITION BY ipp_code ORDER BY changed_at
        ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      ),
      toDateTime(0)
    ),
    toDateTime('2099-12-31 23:59:59')
  ) AS valid_to
FROM {{ ref('stg_gin_insured_property_props') }}
ORDER BY ipp_code, valid_from
