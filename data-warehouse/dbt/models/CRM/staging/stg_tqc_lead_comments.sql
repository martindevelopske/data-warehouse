-- source: CRM.tq_crm.tqc_lead_comments  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lcmnt_code') AS lcmnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lcmnt_lds_code') AS lcmnt_lds_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'lcmnt_usr_code') AS lcmnt_usr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lcmnt_comment') AS lcmnt_comment,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lcmnt_date') AS lcmnt_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lcmnt_usr_name') AS lcmnt_usr_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lcmnt_disposition') AS lcmnt_disposition,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_lead_comments'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
