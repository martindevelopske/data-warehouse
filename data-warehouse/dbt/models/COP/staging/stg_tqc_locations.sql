-- source: COP.tq_crm.tqc_locations  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'LOC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'LOC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'loc_code')) AS loc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LOC_TWN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'LOC_TWN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'loc_twn_code')) AS loc_twn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LOC_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'LOC_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'loc_sht_desc')) AS loc_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LOC_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'LOC_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'loc_name')) AS loc_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LOC_LANDMARK'), JSONExtractString(if(op = 'd', before_data, after_data), 'LOC_LANDMARK'), JSONExtractString(if(op = 'd', before_data, after_data), 'loc_landmark')) AS loc_landmark,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_locations'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
