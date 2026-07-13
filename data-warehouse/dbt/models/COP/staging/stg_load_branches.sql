-- source: COP.tq_crm.load_branches  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRN_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRN_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'brn_sht_desc')) AS brn_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'BRN_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'BRN_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'brn_code')) AS brn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'REGION'), JSONExtractString(if(op = 'd', before_data, after_data), 'REGION'), JSONExtractString(if(op = 'd', before_data, after_data), 'region')) AS region,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'load_branches'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
