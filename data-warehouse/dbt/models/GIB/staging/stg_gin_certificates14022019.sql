-- source: GIB.tq_gis.gin_certificates14022019  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cer_code')  AS cer_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cer_cert_no') AS cer_cert_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cer_descn') AS cer_descn,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cer_allocation_dt') AS cer_allocation_dt,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cer_ct_code') AS cer_ct_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cer_ct_sht_code') AS cer_ct_sht_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cer_postfix') AS cer_postfix,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cer_prefix') AS cer_prefix,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cer_scl_code') AS cer_scl_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cer_year')  AS cer_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cer_cert_no_to') AS cer_cert_no_to,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cer_lot_id') AS cer_lot_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cer_available_from_no') AS cer_available_from_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cer_type') AS cer_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cer_cer_code') AS cer_cer_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cer_cert_level') AS cer_cert_level,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cer_usr_id') AS cer_usr_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cer_balance') AS cer_balance,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cer_total_allocated') AS cer_total_allocated,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cer_alloc_by') AS cer_alloc_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cer_status') AS cer_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cer_source_agn_code') AS cer_source_agn_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cer_source_agn_sht_desc') AS cer_source_agn_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cer_cto_code') AS cer_cto_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cer_user') AS cer_user,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_certificates14022019'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
