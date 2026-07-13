-- source: COP.tq_crm.tqc_otp  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'OTP_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'OTP_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'otp_code')) AS otp_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OTP_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'OTP_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'otp_value')) AS otp_value,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OTP_PURPOSE'), JSONExtractString(if(op = 'd', before_data, after_data), 'OTP_PURPOSE'), JSONExtractString(if(op = 'd', before_data, after_data), 'otp_purpose')) AS otp_purpose,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OTP_RECIPIENT'), JSONExtractString(if(op = 'd', before_data, after_data), 'OTP_RECIPIENT'), JSONExtractString(if(op = 'd', before_data, after_data), 'otp_recipient')) AS otp_recipient,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OTP_USED'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'OTP_USED'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'otp_used')) AS otp_used,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OTP_EXPIRES'), JSONExtractString(if(op = 'd', before_data, after_data), 'OTP_EXPIRES'), JSONExtractString(if(op = 'd', before_data, after_data), 'otp_expires')) AS otp_expires,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_otp'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
