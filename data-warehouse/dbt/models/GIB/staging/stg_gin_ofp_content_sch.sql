-- source: GIB.tq_gis.gin_ofp_content_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ocs_code')  AS ocs_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ocs_ipu_code') AS ocs_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ocs_si_amt') AS ocs_si_amt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ocs_execess') AS ocs_execess,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ocs_basic_val') AS ocs_basic_val,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ocs_qr_code') AS ocs_qr_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ocs_qsr_code') AS ocs_qsr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_ofp_content_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
