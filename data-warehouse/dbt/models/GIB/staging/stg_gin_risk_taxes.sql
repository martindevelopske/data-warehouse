-- source: GIB.tq_gis.gin_risk_taxes  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'risktx_ipp_code') AS risktx_ipp_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'risktx_ipu_code') AS risktx_ipu_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'risktx_trnt_code') AS risktx_trnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'risktx_amount') AS risktx_amount,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'risktx_rate') AS risktx_rate,
  JSONExtractString(if(op = 'd', before_data, after_data), 'risktx_rate_type') AS risktx_rate_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'risktx_rate_desc') AS risktx_rate_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'risktx_session_id') AS risktx_session_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'risktx_endos_def') AS risktx_endos_def,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_risk_taxes'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
