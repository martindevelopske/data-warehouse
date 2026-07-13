-- source: COP.tq_crm.tqc_subdivisions  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SDIV_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SDIV_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sdiv_code')) AS sdiv_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SDIV_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SDIV_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'sdiv_name')) AS sdiv_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SDIV_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'SDIV_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'sdiv_sht_desc')) AS sdiv_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SDIV_DIV_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SDIV_DIV_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'sdiv_div_code')) AS sdiv_div_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_subdivisions'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
