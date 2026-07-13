-- source: COP.tq_crm.tqc_system_bpm_tickets  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TQSBT_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TQSBT_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tqsbt_id')) AS tqsbt_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TQSBT_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TQSBT_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tqsbt_sys_code')) AS tqsbt_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TQSBT_SYS_MODULE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TQSBT_SYS_MODULE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tqsbt_sys_module')) AS tqsbt_sys_module,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TQSBT_EXECUTION_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'TQSBT_EXECUTION_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'tqsbt_execution_id')) AS tqsbt_execution_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TQSBT_TICKET_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'TQSBT_TICKET_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'tqsbt_ticket_no')) AS tqsbt_ticket_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TQSBT_TICKET_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TQSBT_TICKET_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tqsbt_ticket_code')) AS tqsbt_ticket_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TQSBT_TICKET_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'TQSBT_TICKET_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'tqsbt_ticket_desc')) AS tqsbt_ticket_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TQSBT_TICKET_ACTIVE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TQSBT_TICKET_ACTIVE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tqsbt_ticket_active')) AS tqsbt_ticket_active,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_system_bpm_tickets'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
