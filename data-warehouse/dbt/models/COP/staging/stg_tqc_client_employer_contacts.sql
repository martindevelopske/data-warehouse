-- source: COP.tq_crm.tqc_client_employer_contacts  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'code')) AS code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'clnt_code')) AS clnt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMPLOYER_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'EMPLOYER_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'employer_code')) AS employer_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CONTACT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'CONTACT_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'contact_name')) AS contact_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TITLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TITLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'title')) AS title,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PHONE_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'PHONE_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'phone_number')) AS phone_number,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EMAIL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'EMAIL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'email_address')) AS email_address,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_client_employer_contacts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
