-- source: CRM.tq_crm.tqc_error_instance  topic: CRM_tq_crm_medium
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'erri_id')   AS erri_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'erri_err_id') AS erri_err_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'erri_error_stack') AS erri_error_stack,
  JSONExtractString(if(op = 'd', before_data, after_data), 'erri_call_stack') AS erri_call_stack,
  JSONExtractString(if(op = 'd', before_data, after_data), 'erri_message') AS erri_message,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'erri_system_error_code') AS erri_system_error_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'erri_system_error_message') AS erri_system_error_message,
  JSONExtractString(if(op = 'd', before_data, after_data), 'erri_environment_info') AS erri_environment_info,
  JSONExtractString(if(op = 'd', before_data, after_data), 'erri_created_on') AS erri_created_on,
  JSONExtractString(if(op = 'd', before_data, after_data), 'erri_created_by') AS erri_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'erri_changed_on') AS erri_changed_on,
  JSONExtractString(if(op = 'd', before_data, after_data), 'erri_changed_by') AS erri_changed_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_medium
WHERE source_table = 'tqc_error_instance'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
