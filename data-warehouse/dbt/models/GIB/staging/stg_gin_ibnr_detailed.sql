-- source: GIB.tq_gis.gin_ibnr_detailed  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ib_code')   AS ib_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ib_uirans_code') AS ib_uirans_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ib_scl_code') AS ib_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ib_brn_code') AS ib_brn_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ib_cur_code') AS ib_cur_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ib_pol_policy_no') AS ib_pol_policy_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ib_pol_batch_no') AS ib_pol_batch_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ib_ipu_code') AS ib_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ib_property_id') AS ib_property_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ib_policy_cover_from') AS ib_policy_cover_from,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ib_policy_cover_to') AS ib_policy_cover_to,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ib_gross_prem') AS ib_gross_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ib_mand_prem') AS ib_mand_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ib_quota_prem') AS ib_quota_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ib_fstsup_prem') AS ib_fstsup_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ib_secsup_prem') AS ib_secsup_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ib_facre_prem') AS ib_facre_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ib_facob_prem') AS ib_facob_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ib_pool_prem') AS ib_pool_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ib_cur_rate') AS ib_cur_rate,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ib_own_prem') AS ib_own_prem,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ib_grs_premium') AS ib_grs_premium,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ibnr_detailed'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
