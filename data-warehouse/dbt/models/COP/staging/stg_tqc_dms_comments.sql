-- source: COP.tq_crm.tqc_dms_comments  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TDMS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TDMS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tdms_code')) AS tdms_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TDMS_DOC_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'TDMS_DOC_ID'), JSONExtractString(if(op = 'd', before_data, after_data), 'tdms_doc_id')) AS tdms_doc_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TDMS_DOC_COMMENTS'), JSONExtractString(if(op = 'd', before_data, after_data), 'TDMS_DOC_COMMENTS'), JSONExtractString(if(op = 'd', before_data, after_data), 'tdms_doc_comments')) AS tdms_doc_comments,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TDMS_COMMENT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TDMS_COMMENT_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tdms_comment_date')) AS tdms_comment_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TDMS_DONE_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'TDMS_DONE_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'tdms_done_by')) AS tdms_done_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TDMS_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TDMS_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tdms_sys_code')) AS tdms_sys_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_dms_comments'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
