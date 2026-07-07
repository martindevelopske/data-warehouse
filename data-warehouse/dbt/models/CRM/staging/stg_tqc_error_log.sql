-- source: CRM.tq_crm.tqc_error_log  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'errl_id')   AS errl_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'errl_context') AS errl_context,
  JSONExtractString(if(op = 'd', before_data, after_data), 'errl_text') AS errl_text,
  JSONExtractString(if(op = 'd', before_data, after_data), 'errl_call_stack') AS errl_call_stack,
  JSONExtractString(if(op = 'd', before_data, after_data), 'errl_created_on') AS errl_created_on,
  JSONExtractString(if(op = 'd', before_data, after_data), 'errl_created_by') AS errl_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'errl_changed_on') AS errl_changed_on,
  JSONExtractString(if(op = 'd', before_data, after_data), 'errl_changed_by') AS errl_changed_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_error_log'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
