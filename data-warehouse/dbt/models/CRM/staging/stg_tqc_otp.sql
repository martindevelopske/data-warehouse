-- source: CRM.tq_crm.tqc_otp  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'otp_code') AS otp_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'otp_value') AS otp_value,
  JSONExtractString(if(op = 'd', before_data, after_data), 'otp_purpose') AS otp_purpose,
  JSONExtractString(if(op = 'd', before_data, after_data), 'otp_recipient') AS otp_recipient,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'otp_used')  AS otp_used,
  JSONExtractString(if(op = 'd', before_data, after_data), 'otp_expires') AS otp_expires,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'tqc_otp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
