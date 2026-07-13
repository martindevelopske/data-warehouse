-- source: COP.tq_crm.tqc_client_web_pwd_hist  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CWWPH_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CWWPH_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cwwph_code')) AS cwwph_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CWWPH_ACWA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CWWPH_ACWA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'cwwph_acwa_code')) AS cwwph_acwa_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CWWPH_ACWA_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'CWWPH_ACWA_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'cwwph_acwa_username')) AS cwwph_acwa_username,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CWWPH_PWD'), JSONExtractString(if(op = 'd', before_data, after_data), 'CWWPH_PWD'), JSONExtractString(if(op = 'd', before_data, after_data), 'cwwph_pwd')) AS cwwph_pwd,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CWWPH_PWD_CHANGE_DT'), JSONExtractString(if(op = 'd', before_data, after_data), 'CWWPH_PWD_CHANGE_DT'), JSONExtractString(if(op = 'd', before_data, after_data), 'cwwph_pwd_change_dt')) AS cwwph_pwd_change_dt,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACWA_PWD_CHANGE_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACWA_PWD_CHANGE_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'acwa_pwd_change_by')) AS acwa_pwd_change_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_client_web_pwd_hist'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
