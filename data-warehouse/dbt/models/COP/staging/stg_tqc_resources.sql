-- source: COP.tq_crm.tqc_resources  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RES_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RES_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'res_code')) AS res_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'RES_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'RES_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'res_desc')) AS res_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_resources'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
