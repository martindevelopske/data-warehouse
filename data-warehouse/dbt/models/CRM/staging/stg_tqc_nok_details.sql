-- source: CRM.tq_crm.tqc_nok_details  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'nok_code')  AS nok_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'nok_tpa_code') AS nok_tpa_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'nok_fullname') AS nok_fullname,
  JSONExtractString(if(op = 'd', before_data, after_data), 'nok_identity_type') AS nok_identity_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'nok_identity_number') AS nok_identity_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'nok_email_address') AS nok_email_address,
  JSONExtractString(if(op = 'd', before_data, after_data), 'nok_sms_number') AS nok_sms_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'nok_phone_number') AS nok_phone_number,
  JSONExtractString(if(op = 'd', before_data, after_data), 'nok_relationship') AS nok_relationship,
  JSONExtractString(if(op = 'd', before_data, after_data), 'nok_created_by') AS nok_created_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'nok_created_date') AS nok_created_date,
  JSONExtractString(if(op = 'd', before_data, after_data), 'nok_modified_by') AS nok_modified_by,
  JSONExtractString(if(op = 'd', before_data, after_data), 'nok_modified_date') AS nok_modified_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_nok_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
