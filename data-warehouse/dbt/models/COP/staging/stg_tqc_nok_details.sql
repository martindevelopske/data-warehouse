-- source: COP.tq_crm.tqc_nok_details  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'NOK_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'NOK_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'nok_code')) AS nok_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'NOK_TPA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'NOK_TPA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'nok_tpa_code')) AS nok_tpa_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'NOK_FULLNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'NOK_FULLNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'nok_fullname')) AS nok_fullname,
  if(JSONHas(if(op = 'd', before_data, after_data), 'NOK_IDENTITY_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'NOK_IDENTITY_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'nok_identity_type')) AS nok_identity_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'NOK_IDENTITY_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'NOK_IDENTITY_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'nok_identity_number')) AS nok_identity_number,
  if(JSONHas(if(op = 'd', before_data, after_data), 'NOK_EMAIL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'NOK_EMAIL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'nok_email_address')) AS nok_email_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'NOK_SMS_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'NOK_SMS_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'nok_sms_number')) AS nok_sms_number,
  if(JSONHas(if(op = 'd', before_data, after_data), 'NOK_PHONE_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'NOK_PHONE_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'nok_phone_number')) AS nok_phone_number,
  if(JSONHas(if(op = 'd', before_data, after_data), 'NOK_RELATIONSHIP'), JSONExtractString(if(op = 'd', before_data, after_data), 'NOK_RELATIONSHIP'), JSONExtractString(if(op = 'd', before_data, after_data), 'nok_relationship')) AS nok_relationship,
  if(JSONHas(if(op = 'd', before_data, after_data), 'NOK_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'NOK_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'nok_created_by')) AS nok_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'NOK_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'NOK_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'nok_created_date')) AS nok_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'NOK_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'NOK_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'nok_modified_by')) AS nok_modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'NOK_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'NOK_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'nok_modified_date')) AS nok_modified_date,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_nok_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
