-- source: CRM.tq_crm.tqc_system_objects  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'obj_code')  AS obj_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'obj_sys_code') AS obj_sys_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'obj_name') AS obj_name,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'obj_ot_code') AS obj_ot_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'obj_help') AS obj_help,
  JSONExtractString(if(op = 'd', before_data, after_data), 'obj_label') AS obj_label,
  JSONExtractString(if(op = 'd', before_data, after_data), 'obj_file_name') AS obj_file_name,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_system_objects'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
