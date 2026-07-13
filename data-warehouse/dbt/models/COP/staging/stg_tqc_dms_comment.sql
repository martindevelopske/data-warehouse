-- source: COP.tq_crm.tqc_dms_comment  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'DMS_DOC_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'DMS_DOC_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'dms_doc_id')) AS dms_doc_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DMS_COMMENT'), JSONExtractString(if(op = 'd', before_data, after_data), 'DMS_COMMENT'), JSONExtractString(if(op = 'd', before_data, after_data), 'dms_comment')) AS dms_comment,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DMS_USER'), JSONExtractString(if(op = 'd', before_data, after_data), 'DMS_USER'), JSONExtractString(if(op = 'd', before_data, after_data), 'dms_user')) AS dms_user,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DMS_DATE_CREATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'DMS_DATE_CREATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'dms_date_created')) AS dms_date_created,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DMS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DMS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dms_code')) AS dms_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DMS_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DMS_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dms_sys_code')) AS dms_sys_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_dms_comment'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
