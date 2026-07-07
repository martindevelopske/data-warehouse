-- source: CRM.tq_crm.update_user_org  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usr_code')  AS usr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_username') AS usr_username,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_email') AS usr_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'usr_status') AS usr_status,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'usr_org_code') AS usr_org_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'update_user_org'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
