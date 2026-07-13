-- source: COP.tq_crm.load_states  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'STS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'STS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sts_code')) AS sts_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STS_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'STS_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sts_cou_code')) AS sts_cou_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STS_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'STS_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'sts_sht_desc')) AS sts_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STS_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'STS_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'sts_name')) AS sts_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'load_states'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
