-- source: COP.tq_crm.tqc_incident_types  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'INCT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'INCT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'inct_code')) AS inct_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INCT_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'INCT_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'inct_sht_desc')) AS inct_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INCT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'INCT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'inct_desc')) AS inct_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'INCT_OWNER'), JSONExtractString(if(op = 'd', before_data, after_data), 'INCT_OWNER'), JSONExtractString(if(op = 'd', before_data, after_data), 'inct_owner')) AS inct_owner,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_incident_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
