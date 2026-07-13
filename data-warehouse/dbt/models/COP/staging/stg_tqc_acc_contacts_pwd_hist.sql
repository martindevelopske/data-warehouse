-- source: COP.tq_crm.tqc_acc_contacts_pwd_hist  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACCPH_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ACCPH_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'accph_code')) AS accph_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACCPH_ACCC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ACCPH_ACCC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'accph_accc_code')) AS accph_accc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACCPH_ACCC_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACCPH_ACCC_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'accph_accc_username')) AS accph_accc_username,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACCPH_PWD'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACCPH_PWD'), JSONExtractString(if(op = 'd', before_data, after_data), 'accph_pwd')) AS accph_pwd,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACCPH_PWD_CHANGE_DT'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACCPH_PWD_CHANGE_DT'), JSONExtractString(if(op = 'd', before_data, after_data), 'accph_pwd_change_dt')) AS accph_pwd_change_dt,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACCC_PWD_CHANGE_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACCC_PWD_CHANGE_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'accc_pwd_change_by')) AS accc_pwd_change_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_acc_contacts_pwd_hist'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
