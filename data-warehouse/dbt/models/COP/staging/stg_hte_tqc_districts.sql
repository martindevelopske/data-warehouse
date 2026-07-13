-- source: COP.tq_crm.hte_tqc_districts  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'RN_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'rn_')) AS rn_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DIST_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DIST_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dist_code')) AS dist_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DIST_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DIST_COU_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dist_cou_code')) AS dist_cou_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DIST_STS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DIST_STS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dist_sts_code')) AS dist_sts_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DIST_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'DIST_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'dist_name')) AS dist_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DIST_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'DIST_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'dist_sht_desc')) AS dist_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'hte_tqc_districts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
