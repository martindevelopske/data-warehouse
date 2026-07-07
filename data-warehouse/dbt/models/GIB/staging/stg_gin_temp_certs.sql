-- source: GIB.tq_gis.gin_temp_certs  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'tmpc_cert_no') AS tmpc_cert_no,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tmpc_type') AS tmpc_type,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tmpc_cert_year') AS tmpc_cert_year,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tmpc_agnt_agent_code') AS tmpc_agnt_agent_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tmpc_agnt_sht_desc') AS tmpc_agnt_sht_desc,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tmpc_cer_code') AS tmpc_cer_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tmpc_agc_code') AS tmpc_agc_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tmpc_scl_code') AS tmpc_scl_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_temp_certs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
