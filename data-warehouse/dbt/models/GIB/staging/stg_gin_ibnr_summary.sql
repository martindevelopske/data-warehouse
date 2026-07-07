-- source: GIB.tq_gis.gin_ibnr_summary  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibnr_code') AS ibnr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibnr_uirans_code') AS ibnr_uirans_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibnr_scl_code') AS ibnr_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibnr_brn_code') AS ibnr_brn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibnr_cur_code') AS ibnr_cur_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibnr_grs_prem') AS ibnr_grs_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibnr_man_prem') AS ibnr_man_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibnr_quota_prem') AS ibnr_quota_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibnr_fstsup_prem') AS ibnr_fstsup_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibnr_secsup_prem') AS ibnr_secsup_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibnr_facre_prem') AS ibnr_facre_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibnr_own_prem') AS ibnr_own_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibnr_prev_ibnr_code') AS ibnr_prev_ibnr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibnr_cur_rate') AS ibnr_cur_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibnr_gross_premium') AS ibnr_gross_premium,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibnr_facre_obibnr_tot') AS ibnr_facre_obibnr_tot,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibnr_pool_ibnr_tot') AS ibnr_pool_ibnr_tot,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibnr_own_ibnr_tot') AS ibnr_own_ibnr_tot,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibnr_facre_ibnr_tot') AS ibnr_facre_ibnr_tot,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibnr_secsup_ibnr_tot') AS ibnr_secsup_ibnr_tot,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibnr_quota_ibnr_tot') AS ibnr_quota_ibnr_tot,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibnr_grs_ibnr_tot') AS ibnr_grs_ibnr_tot,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibnr_fstsup_ibnr_tot') AS ibnr_fstsup_ibnr_tot,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ibnr_man_ibnr_tot') AS ibnr_man_ibnr_tot,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ibnr_summary'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
