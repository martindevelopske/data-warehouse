-- source: COP.tq_crm.tqc_courts_name  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CTN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CTN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ctn_code')) AS ctn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CTN_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'CTN_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'ctn_sht_desc')) AS ctn_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CTN_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'CTN_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'ctn_name')) AS ctn_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CTN_LOCATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'CTN_LOCATION'), JSONExtractString(if(op = 'd', before_data, after_data), 'ctn_location')) AS ctn_location,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_courts_name'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
