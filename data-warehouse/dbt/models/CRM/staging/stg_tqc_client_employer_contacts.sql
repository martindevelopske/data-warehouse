-- source: CRM.tq_crm.tqc_client_employer_contacts  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'code')      AS code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'clnt_code') AS clnt_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'employer_code') AS employer_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'contact_name') AS contact_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'title')    AS title,
  JSONExtractString(if(op = 'd', before_data, after_data), 'phone_number') AS phone_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'email_address') AS email_address,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_client_employer_contacts'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
