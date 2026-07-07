-- source: CRM.tq_crm.tqc_syslms_sms  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'tssl_desc') AS tssl_desc,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tssl_url') AS tssl_url,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tssl_username') AS tssl_username,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tssl_password') AS tssl_password,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tssl_source') AS tssl_source,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tssl_code') AS tssl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tssl_default') AS tssl_default,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'tssl_connectorrule') AS tssl_connectorrule,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_syslms_sms'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
