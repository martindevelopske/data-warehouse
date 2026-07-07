-- source: CRM.tq_crm.tqc_error  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'err_id')    AS err_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'err_error_category_name') AS err_error_category_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'err_code')  AS err_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'err_name') AS err_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'err_description') AS err_description,
  JSONExtractString(if(op = 'd', before_data, after_data), 'err_substitute_string') AS err_substitute_string,
  JSONExtractString(if(op = 'd', before_data, after_data), 'err_recommendation') AS err_recommendation,
  JSONExtractString(if(op = 'd', before_data, after_data), 'err_created_on') AS err_created_on,
  JSONExtractString(if(op = 'd', before_data, after_data), 'err_created_by') AS err_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'err_changed_on') AS err_changed_on,
  JSONExtractString(if(op = 'd', before_data, after_data), 'err_changed_by') AS err_changed_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'err_sys_code') AS err_sys_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'err_serrm_code') AS err_serrm_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_error'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
