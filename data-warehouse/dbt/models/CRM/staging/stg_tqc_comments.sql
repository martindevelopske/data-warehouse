-- source: CRM.tq_crm.tqc_comments  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmnt_code') AS cmnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cmnt_prp_code') AS cmnt_prp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmnt_comment') AS cmnt_comment,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmnt_status') AS cmnt_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmnt_by')  AS cmnt_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmnt_date') AS cmnt_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmnt_wef') AS cmnt_wef,
  JSONExtractString(if(op = 'd', before_data, after_data), 'cmnt_wet') AS cmnt_wet,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_comments'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
