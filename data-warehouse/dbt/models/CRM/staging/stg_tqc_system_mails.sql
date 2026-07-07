-- source: CRM.tq_crm.tqc_system_mails  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_type') AS mail_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_server_name') AS mail_server_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_host') AS mail_host,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_username') AS mail_username,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_password') AS mail_password,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'mail_port') AS mail_port,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_email') AS mail_email,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_in_out') AS mail_in_out,
  JSONExtractString(if(op = 'd', before_data, after_data), 'mail_secure') AS mail_secure,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_system_mails'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
