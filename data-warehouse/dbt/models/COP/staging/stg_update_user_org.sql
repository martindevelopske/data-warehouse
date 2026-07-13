-- source: COP.tq_crm.update_user_org  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usr_code')) AS usr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USR_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'USR_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'usr_username')) AS usr_username,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USR_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'USR_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'usr_email')) AS usr_email,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USR_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'USR_STATUS'), JSONExtractString(if(op = 'd', before_data, after_data), 'usr_status')) AS usr_status,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USR_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'USR_ORG_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'usr_org_code')) AS usr_org_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'update_user_org'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
