-- source: COP.tq_crm.tqc_system_sms  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSS_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSS_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'tss_desc')) AS tss_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSS_URL'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSS_URL'), JSONExtractString(if(op = 'd', before_data, after_data), 'tss_url')) AS tss_url,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSS_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSS_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'tss_username')) AS tss_username,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSS_PASSWORD'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSS_PASSWORD'), JSONExtractString(if(op = 'd', before_data, after_data), 'tss_password')) AS tss_password,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSS_SOURCE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSS_SOURCE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tss_source')) AS tss_source,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tss_code')) AS tss_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSS_DEFAULT'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSS_DEFAULT'), JSONExtractString(if(op = 'd', before_data, after_data), 'tss_default')) AS tss_default,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSS_CONNECTORRULE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSS_CONNECTORRULE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tss_connectorrule')) AS tss_connectorrule,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSS_PROXY_URL'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSS_PROXY_URL'), JSONExtractString(if(op = 'd', before_data, after_data), 'tss_proxy_url')) AS tss_proxy_url,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSS_PROXY_APP'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSS_PROXY_APP'), JSONExtractString(if(op = 'd', before_data, after_data), 'tss_proxy_app')) AS tss_proxy_app,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSS_HARSHED_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSS_HARSHED_NO'), JSONExtractString(if(op = 'd', before_data, after_data), 'tss_harshed_no')) AS tss_harshed_no,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_system_sms'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
