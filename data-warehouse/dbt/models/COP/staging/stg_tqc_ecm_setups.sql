-- source: COP.tq_crm.tqc_ecm_setups  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'EST_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'EST_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'est_code')) AS est_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EST_ECM_URL'), JSONExtractString(if(op = 'd', before_data, after_data), 'EST_ECM_URL'), JSONExtractString(if(op = 'd', before_data, after_data), 'est_ecm_url')) AS est_ecm_url,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EST_ECM_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'EST_ECM_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'est_ecm_username')) AS est_ecm_username,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EST_ECM_PASSWORD'), JSONExtractString(if(op = 'd', before_data, after_data), 'EST_ECM_PASSWORD'), JSONExtractString(if(op = 'd', before_data, after_data), 'est_ecm_password')) AS est_ecm_password,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EST_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'EST_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'est_sys_code')) AS est_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EST_ROOT_FOLDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'EST_ROOT_FOLDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'est_root_folder')) AS est_root_folder,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EST_ECM_PROXY_USER'), JSONExtractString(if(op = 'd', before_data, after_data), 'EST_ECM_PROXY_USER'), JSONExtractString(if(op = 'd', before_data, after_data), 'est_ecm_proxy_user')) AS est_ecm_proxy_user,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EST_ECM_PROXY_PWORD'), JSONExtractString(if(op = 'd', before_data, after_data), 'EST_ECM_PROXY_PWORD'), JSONExtractString(if(op = 'd', before_data, after_data), 'est_ecm_proxy_pword')) AS est_ecm_proxy_pword,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_ecm_setups'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
