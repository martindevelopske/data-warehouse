-- source: GIB.tq_gis.gin_risk_profile_risks  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rprofr_code') AS rprofr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rprofr_rprofd_code') AS rprofr_rprofd_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rprofr_rskrg_code') AS rprofr_rskrg_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rprofr_band_range_from') AS rprofr_band_range_from,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rprofr_band_range_to') AS rprofr_band_range_to,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rprofr_tran_type') AS rprofr_tran_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rprofr_rskrg_ipu_id') AS rprofr_rskrg_ipu_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rprofr_rskrg_ipu_property_id') AS rprofr_rskrg_ipu_property_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rprofr_rskrg_risk_cover_from') AS rprofr_rskrg_risk_cover_from,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rprofr_rskrg_risk_cover_to') AS rprofr_rskrg_risk_cover_to,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rprofr_rskrg_uw_yr') AS rprofr_rskrg_uw_yr,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rprofr_net_si') AS rprofr_net_si,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rprofr_grs_si') AS rprofr_grs_si,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rprofr_prem') AS rprofr_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rprofr_comp_net_ret') AS rprofr_comp_net_ret,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rprofr_pol_policy_no') AS rprofr_pol_policy_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rprofr_pol_ren_endos_no') AS rprofr_pol_ren_endos_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rprofr_fstsup_prem') AS rprofr_fstsup_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rprofr_fstsupsi') AS rprofr_fstsupsi,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rprofr_secsup_prem') AS rprofr_secsup_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rprofr_secsupsi') AS rprofr_secsupsi,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rprofr_mand_prem') AS rprofr_mand_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rprofr_mandsi') AS rprofr_mandsi,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rprofr_qs_prem') AS rprofr_qs_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rprofr_qssi') AS rprofr_qssi,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rprofr_facre_prem') AS rprofr_facre_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rprofr_facresi') AS rprofr_facresi,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rprofr_cur_code') AS rprofr_cur_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'rprofr_cur_symbol') AS rprofr_cur_symbol,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_risk_profile_risks'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
