-- source: COP.tq_crm.tqc_specializations  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPZ_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPZ_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spz_code')) AS spz_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPZ_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPZ_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'spz_sht_desc')) AS spz_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPZ_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SPZ_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'spz_name')) AS spz_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SPZ_OCC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SPZ_OCC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'spz_occ_code')) AS spz_occ_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_specializations'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
