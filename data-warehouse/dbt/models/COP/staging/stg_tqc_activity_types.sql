-- source: COP.tq_crm.tqc_activity_types  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACTY_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ACTY_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'acty_code')) AS acty_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACTY_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ACTY_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'acty_sys_code')) AS acty_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACTY_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACTY_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'acty_desc')) AS acty_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_activity_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
