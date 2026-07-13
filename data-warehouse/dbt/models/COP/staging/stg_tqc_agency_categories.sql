-- source: COP.tq_crm.tqc_agency_categories  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'AGC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'agc_code')) AS agc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGC_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGC_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'agc_sht_desc')) AS agc_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'AGC_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'AGC_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'agc_desc')) AS agc_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_agency_categories'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
