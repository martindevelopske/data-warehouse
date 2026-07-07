-- source: GIB.tq_gis.gin_option_extensions_sch  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oes_code')  AS oes_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'oes_desc') AS oes_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'oes_items') AS oes_items,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oes_limit') AS oes_limit,
  JSONExtractString(if(op = 'd', before_data, after_data), 'oes_risk_type') AS oes_risk_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'oes_done') AS oes_done,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'oes_scl_code') AS oes_scl_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_option_extensions_sch'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
