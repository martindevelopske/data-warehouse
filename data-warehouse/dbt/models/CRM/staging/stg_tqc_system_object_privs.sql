-- source: CRM.tq_crm.tqc_system_object_privs  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sop_obj_code') AS sop_obj_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sop_srl_code') AS sop_srl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sop_insert') AS sop_insert,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sop_delete') AS sop_delete,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sop_select') AS sop_select,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sop_update') AS sop_update,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sop_execute') AS sop_execute,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_system_object_privs'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
