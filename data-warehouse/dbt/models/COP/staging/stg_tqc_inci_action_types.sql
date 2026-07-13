-- source: COP.tq_crm.tqc_inci_action_types  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'ICTY_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ICTY_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'icty_code')) AS icty_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ICTY_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'ICTY_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'icty_sht_desc')) AS icty_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ICTY_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'ICTY_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'icty_desc')) AS icty_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ICTY_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ICTY_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'icty_date')) AS icty_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_inci_action_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
