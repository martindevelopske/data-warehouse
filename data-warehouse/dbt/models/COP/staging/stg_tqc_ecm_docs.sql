-- source: COP.tq_crm.tqc_ecm_docs  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'ED_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ED_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ed_code')) AS ed_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ED_SDT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ED_SDT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ed_sdt_code')) AS ed_sdt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ED_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'ED_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'ed_sht_desc')) AS ed_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ED_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'ED_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'ed_desc')) AS ed_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_ecm_docs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
