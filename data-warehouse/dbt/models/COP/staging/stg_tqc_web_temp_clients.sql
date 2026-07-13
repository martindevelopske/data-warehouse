-- source: COP.tq_crm.tqc_web_temp_clients  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'WTMP_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'WTMP_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'wtmp_clnt_code')) AS wtmp_clnt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WTMP_CLNT_TITLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'WTMP_CLNT_TITLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'wtmp_clnt_title')) AS wtmp_clnt_title,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WTMP_CLNT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'WTMP_CLNT_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'wtmp_clnt_type')) AS wtmp_clnt_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WTMP_CLNT_FNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'WTMP_CLNT_FNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'wtmp_clnt_fname')) AS wtmp_clnt_fname,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WTMP_CLNT_MNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'WTMP_CLNT_MNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'wtmp_clnt_mname')) AS wtmp_clnt_mname,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WTMP_CLNT_LNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'WTMP_CLNT_LNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'wtmp_clnt_lname')) AS wtmp_clnt_lname,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WTMP_CLNT_DOB'), JSONExtractString(if(op = 'd', before_data, after_data), 'WTMP_CLNT_DOB'), JSONExtractString(if(op = 'd', before_data, after_data), 'wtmp_clnt_dob')) AS wtmp_clnt_dob,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WTMP_CLNT_VERIF_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'WTMP_CLNT_VERIF_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'wtmp_clnt_verif_type')) AS wtmp_clnt_verif_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WTMP_CLNT_VERIF_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'WTMP_CLNT_VERIF_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'wtmp_clnt_verif_code')) AS wtmp_clnt_verif_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WTMP_CLNT_VERIF_EXPIRES_AT'), JSONExtractString(if(op = 'd', before_data, after_data), 'WTMP_CLNT_VERIF_EXPIRES_AT'), JSONExtractString(if(op = 'd', before_data, after_data), 'wtmp_clnt_verif_expires_at')) AS wtmp_clnt_verif_expires_at,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WTMP_CLNT_GENDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'WTMP_CLNT_GENDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'wtmp_clnt_gender')) AS wtmp_clnt_gender,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WTMP_CLNT_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'WTMP_CLNT_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'wtmp_clnt_email')) AS wtmp_clnt_email,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WTMP_CLNT_MOBILE_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'WTMP_CLNT_MOBILE_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'wtmp_clnt_mobile_no')) AS wtmp_clnt_mobile_no,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WTMP_CLNT_VERIF_TOKEN'), JSONExtractString(if(op = 'd', before_data, after_data), 'WTMP_CLNT_VERIF_TOKEN'), JSONExtractString(if(op = 'd', before_data, after_data), 'wtmp_clnt_verif_token')) AS wtmp_clnt_verif_token,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WTMP_CLNT_MOBILE_NO_VERIFIED'), JSONExtractString(if(op = 'd', before_data, after_data), 'WTMP_CLNT_MOBILE_NO_VERIFIED'), JSONExtractString(if(op = 'd', before_data, after_data), 'wtmp_clnt_mobile_no_verified')) AS wtmp_clnt_mobile_no_verified,
  if(JSONHas(if(op = 'd', before_data, after_data), 'WTMP_CLNT_EMAIL_VERIFIED'), JSONExtractString(if(op = 'd', before_data, after_data), 'WTMP_CLNT_EMAIL_VERIFIED'), JSONExtractString(if(op = 'd', before_data, after_data), 'wtmp_clnt_email_verified')) AS wtmp_clnt_email_verified,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_web_temp_clients'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
