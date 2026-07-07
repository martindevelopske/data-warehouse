-- source: CRM.tq_crm.tqc_activity_tasks  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'at_code')   AS at_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'at_act_code') AS at_act_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'at_date_from') AS at_date_from,
  JSONExtractString(if(op = 'd', before_data, after_data), 'at_date_to') AS at_date_to,
  JSONExtractString(if(op = 'd', before_data, after_data), 'at_subject') AS at_subject,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'at_status_id') AS at_status_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'at_priority_code') AS at_priority_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'at_acc_code') AS at_acc_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_activity_tasks'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
