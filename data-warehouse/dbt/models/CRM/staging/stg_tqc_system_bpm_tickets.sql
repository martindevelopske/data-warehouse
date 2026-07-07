-- source: CRM.tq_crm.tqc_system_bpm_tickets  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tqsbt_id')  AS tqsbt_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tqsbt_sys_code') AS tqsbt_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tqsbt_sys_module') AS tqsbt_sys_module,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tqsbt_execution_id') AS tqsbt_execution_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tqsbt_ticket_no') AS tqsbt_ticket_no,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tqsbt_ticket_code') AS tqsbt_ticket_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tqsbt_ticket_desc') AS tqsbt_ticket_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tqsbt_ticket_active') AS tqsbt_ticket_active,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_system_bpm_tickets'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
