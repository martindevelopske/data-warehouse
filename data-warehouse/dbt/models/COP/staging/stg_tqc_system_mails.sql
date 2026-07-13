-- source: COP.tq_crm.tqc_system_mails  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'MAIL_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'MAIL_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'mail_type')) AS mail_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MAIL_SERVER_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'MAIL_SERVER_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'mail_server_name')) AS mail_server_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MAIL_HOST'), JSONExtractString(if(op = 'd', before_data, after_data), 'MAIL_HOST'), JSONExtractString(if(op = 'd', before_data, after_data), 'mail_host')) AS mail_host,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MAIL_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'MAIL_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'mail_username')) AS mail_username,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MAIL_PASSWORD'), JSONExtractString(if(op = 'd', before_data, after_data), 'MAIL_PASSWORD'), JSONExtractString(if(op = 'd', before_data, after_data), 'mail_password')) AS mail_password,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MAIL_PORT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'MAIL_PORT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'mail_port')) AS mail_port,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MAIL_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'MAIL_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'mail_email')) AS mail_email,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MAIL_IN_OUT'), JSONExtractString(if(op = 'd', before_data, after_data), 'MAIL_IN_OUT'), JSONExtractString(if(op = 'd', before_data, after_data), 'mail_in_out')) AS mail_in_out,
  if(JSONHas(if(op = 'd', before_data, after_data), 'MAIL_SECURE'), JSONExtractString(if(op = 'd', before_data, after_data), 'MAIL_SECURE'), JSONExtractString(if(op = 'd', before_data, after_data), 'mail_secure')) AS mail_secure,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_system_mails'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
