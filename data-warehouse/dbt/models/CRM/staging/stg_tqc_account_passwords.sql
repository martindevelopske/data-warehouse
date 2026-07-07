-- source: CRM.tq_crm.tqc_account_passwords  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pwd_code')  AS pwd_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pwd_value') AS pwd_value,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'pwd_user_code') AS pwd_user_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pwd_user_type') AS pwd_user_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'pwd_created_date') AS pwd_created_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_account_passwords'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
