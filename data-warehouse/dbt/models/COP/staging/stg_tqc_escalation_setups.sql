-- source: COP.tq_crm.tqc_escalation_setups  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TQES_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TQES_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tqes_id')) AS tqes_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TQES_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TQES_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tqes_sys_code')) AS tqes_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TQES_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'TQES_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'tqes_desc')) AS tqes_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_escalation_setups'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
