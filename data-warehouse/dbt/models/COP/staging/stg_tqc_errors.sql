-- source: COP.tq_crm.tqc_errors  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'GERROR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'GERROR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'gerror_code')) AS gerror_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GERROR_MODULE'), JSONExtractString(if(op = 'd', before_data, after_data), 'GERROR_MODULE'), JSONExtractString(if(op = 'd', before_data, after_data), 'gerror_module')) AS gerror_module,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GERROR_OBJECT'), JSONExtractString(if(op = 'd', before_data, after_data), 'GERROR_OBJECT'), JSONExtractString(if(op = 'd', before_data, after_data), 'gerror_object')) AS gerror_object,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GERROR_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'GERROR_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'gerror_desc')) AS gerror_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_errors'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
