-- source: COP.tq_crm.tqc_system_roles  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SRL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'srl_code')) AS srl_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRL_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SRL_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'srl_sys_code')) AS srl_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRL_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRL_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'srl_name')) AS srl_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRL_CRT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRL_CRT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'srl_crt_date')) AS srl_crt_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRL_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRL_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'srl_sht_desc')) AS srl_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SRL_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'SRL_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'srl_status')) AS srl_status,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_system_roles'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
