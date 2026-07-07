-- source: CRM.tq_crm.tqc_dms_comment  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'dms_doc_id') AS dms_doc_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dms_comment') AS dms_comment,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dms_user') AS dms_user,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dms_date_created') AS dms_date_created,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dms_code')  AS dms_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dms_sys_code') AS dms_sys_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_dms_comment'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
