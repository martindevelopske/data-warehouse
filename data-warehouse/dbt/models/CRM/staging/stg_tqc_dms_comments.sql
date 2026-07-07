-- source: CRM.tq_crm.tqc_dms_comments  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tdms_code') AS tdms_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tdms_doc_id') AS tdms_doc_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tdms_doc_comments') AS tdms_doc_comments,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tdms_comment_date') AS tdms_comment_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tdms_done_by') AS tdms_done_by,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tdms_sys_code') AS tdms_sys_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_dms_comments'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
