-- source: COP.tq_crm.tqc_inc_departments  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'IDEP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'IDEP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'idep_code')) AS idep_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'IDEP_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'IDEP_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'idep_sht_desc')) AS idep_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'IDEP_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'IDEP_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'idep_desc')) AS idep_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'IDEP_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'IDEP_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'idep_sys_code')) AS idep_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'IDEP_BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'IDEP_BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'idep_brn_code')) AS idep_brn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'IDEP_BRN_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'IDEP_BRN_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'idep_brn_sht_desc')) AS idep_brn_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_inc_departments'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
