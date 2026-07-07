-- source: CRM.tq_crm.tqc_user_v6_auth_updates  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'uvau_code') AS uvau_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'uvau_email') AS uvau_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'uvau_pwd_encypt') AS uvau_pwd_encypt,
  JSONExtractString(if(op = 'd', before_data, after_data), 'uvau_entity_type') AS uvau_entity_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'uvau_user_name') AS uvau_user_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'uvau_pwd') AS uvau_pwd,
  JSONExtractString(if(op = 'd', before_data, after_data), 'uvau_status') AS uvau_status,
  JSONExtractString(if(op = 'd', before_data, after_data), 'uvau_tel') AS uvau_tel,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'uvau_usr_code') AS uvau_usr_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'uvau_username') AS uvau_username,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_user_v6_auth_updates'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
