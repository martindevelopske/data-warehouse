-- source: COP.tq_crm.tqc_syslms_sms  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSSL_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSSL_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'tssl_desc')) AS tssl_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSSL_URL'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSSL_URL'), JSONExtractString(if(op = 'd', before_data, after_data), 'tssl_url')) AS tssl_url,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSSL_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSSL_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'tssl_username')) AS tssl_username,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSSL_PASSWORD'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSSL_PASSWORD'), JSONExtractString(if(op = 'd', before_data, after_data), 'tssl_password')) AS tssl_password,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSSL_SOURCE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSSL_SOURCE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tssl_source')) AS tssl_source,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSSL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSSL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tssl_code')) AS tssl_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSSL_DEFAULT'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSSL_DEFAULT'), JSONExtractString(if(op = 'd', before_data, after_data), 'tssl_default')) AS tssl_default,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSSL_CONNECTORRULE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSSL_CONNECTORRULE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tssl_connectorrule')) AS tssl_connectorrule,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_syslms_sms'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
