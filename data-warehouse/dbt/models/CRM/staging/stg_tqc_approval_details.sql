-- source: CRM.tq_crm.tqc_approval_details  topic: CRM_tq_crm_medium
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'apd_id')    AS apd_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'apd_sys_code') AS apd_sys_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'apd_sprsa_code') AS apd_sprsa_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'apd_date_created') AS apd_date_created,
  JSONExtractString(if(op = 'd', before_data, after_data), 'apd_date_approved') AS apd_date_approved,
  JSONExtractString(if(op = 'd', before_data, after_data), 'apd_action') AS apd_action,
  JSONExtractString(if(op = 'd', before_data, after_data), 'apd_comments') AS apd_comments,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'apd_usrid') AS apd_usrid,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'apd_level') AS apd_level,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'apd_trans_id') AS apd_trans_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'apd_description') AS apd_description,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_medium
WHERE source_table = 'tqc_approval_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
