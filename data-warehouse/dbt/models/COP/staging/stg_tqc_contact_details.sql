-- source: COP.tq_crm.tqc_contact_details  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CNTCT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CNTCT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cntct_code')) AS cntct_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CNTCT_TPA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CNTCT_TPA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cntct_tpa_code')) AS cntct_tpa_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CNTCT_TITLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CNTCT_TITLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'cntct_title')) AS cntct_title,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CNTCT_RECEIVE_EDOC'), JSONExtractString(if(op = 'd', before_data, after_data), 'CNTCT_RECEIVE_EDOC'), JSONExtractString(if(op = 'd', before_data, after_data), 'cntct_receive_edoc')) AS cntct_receive_edoc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CNTCT_EMAIL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'CNTCT_EMAIL_ADDRESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'cntct_email_address')) AS cntct_email_address,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CNTCT_SMS_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'CNTCT_SMS_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'cntct_sms_number')) AS cntct_sms_number,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CNTCT_PHONE_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'CNTCT_PHONE_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'cntct_phone_number')) AS cntct_phone_number,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CNTCT_FAX_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'CNTCT_FAX_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'cntct_fax_number')) AS cntct_fax_number,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CNTCT_TITLE_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CNTCT_TITLE_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cntct_title_id')) AS cntct_title_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CNTCT_SOCIAL_MEDIA_URL'), JSONExtractString(if(op = 'd', before_data, after_data), 'CNTCT_SOCIAL_MEDIA_URL'), JSONExtractString(if(op = 'd', before_data, after_data), 'cntct_social_media_url')) AS cntct_social_media_url,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CNTCT_WEBSITE_URL'), JSONExtractString(if(op = 'd', before_data, after_data), 'CNTCT_WEBSITE_URL'), JSONExtractString(if(op = 'd', before_data, after_data), 'cntct_website_url')) AS cntct_website_url,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CNTCT_CONTACT_CHANNEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'CNTCT_CONTACT_CHANNEL'), JSONExtractString(if(op = 'd', before_data, after_data), 'cntct_contact_channel')) AS cntct_contact_channel,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CNTCT_WHATSAPP_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'CNTCT_WHATSAPP_NUMBER'), JSONExtractString(if(op = 'd', before_data, after_data), 'cntct_whatsapp_number')) AS cntct_whatsapp_number,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CNTCT_EMAIL_VERIFIED'), JSONExtractString(if(op = 'd', before_data, after_data), 'CNTCT_EMAIL_VERIFIED'), JSONExtractString(if(op = 'd', before_data, after_data), 'cntct_email_verified')) AS cntct_email_verified,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CNTCT_PHONE_VERIFIED'), JSONExtractString(if(op = 'd', before_data, after_data), 'CNTCT_PHONE_VERIFIED'), JSONExtractString(if(op = 'd', before_data, after_data), 'cntct_phone_verified')) AS cntct_phone_verified,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CNTCT_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CNTCT_MODIFIED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'cntct_modified_date')) AS cntct_modified_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CNTCT_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'CNTCT_MODIFIED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'cntct_modified_by')) AS cntct_modified_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CNTCT_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'CNTCT_CREATED_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'cntct_created_date')) AS cntct_created_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CNTCT_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'CNTCT_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'cntct_created_by')) AS cntct_created_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_contact_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
