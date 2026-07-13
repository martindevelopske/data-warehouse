-- source: COP.tq_crm.tqc_languages  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'LANG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'LANG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'lang_code')) AS lang_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LANG_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'LANG_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'lang_sht_desc')) AS lang_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LANG_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'LANG_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'lang_desc')) AS lang_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LANG_BUNDLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'LANG_BUNDLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'lang_bundle')) AS lang_bundle,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_languages'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
