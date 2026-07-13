-- source: COP.tq_crm.tqc_object_types  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'OT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'OT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ot_code')) AS ot_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OT_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'OT_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'ot_sht_desc')) AS ot_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'OT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'ot_name')) AS ot_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_object_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
