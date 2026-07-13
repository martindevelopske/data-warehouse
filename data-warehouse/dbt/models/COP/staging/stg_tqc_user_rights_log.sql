-- source: COP.tq_crm.tqc_user_rights_log  topic: COP_tq_crm_high
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'URL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'URL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'url_code')) AS url_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'URL_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'URL_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'url_usr_code')) AS url_usr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'URL_USR_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'URL_USR_USERNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'url_usr_username')) AS url_usr_username,
  if(JSONHas(if(op = 'd', before_data, after_data), 'URL_SPRC_PROCESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'URL_SPRC_PROCESS'), JSONExtractString(if(op = 'd', before_data, after_data), 'url_sprc_process')) AS url_sprc_process,
  if(JSONHas(if(op = 'd', before_data, after_data), 'URL_SPRCA_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'URL_SPRCA_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'url_sprca_sht_desc')) AS url_sprca_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'URL_SPRSA_SUB_AREA'), JSONExtractString(if(op = 'd', before_data, after_data), 'URL_SPRSA_SUB_AREA'), JSONExtractString(if(op = 'd', before_data, after_data), 'url_sprsa_sub_area')) AS url_sprsa_sub_area,
  if(JSONHas(if(op = 'd', before_data, after_data), 'URL_PRCS_AREA'), JSONExtractString(if(op = 'd', before_data, after_data), 'URL_PRCS_AREA'), JSONExtractString(if(op = 'd', before_data, after_data), 'url_prcs_area')) AS url_prcs_area,
  if(JSONHas(if(op = 'd', before_data, after_data), 'URL_PRSC_SUB_AREA'), JSONExtractString(if(op = 'd', before_data, after_data), 'URL_PRSC_SUB_AREA'), JSONExtractString(if(op = 'd', before_data, after_data), 'url_prsc_sub_area')) AS url_prsc_sub_area,
  if(JSONHas(if(op = 'd', before_data, after_data), 'URL_SYS_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'URL_SYS_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'url_sys_code')) AS url_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'URL_SRLS_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'URL_SRLS_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'url_srls_code')) AS url_srls_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'URL_AMOUNT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'URL_AMOUNT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'url_amount')) AS url_amount,
  if(JSONHas(if(op = 'd', before_data, after_data), 'URL_DR_CR'), JSONExtractString(if(op = 'd', before_data, after_data), 'URL_DR_CR'), JSONExtractString(if(op = 'd', before_data, after_data), 'url_dr_cr')) AS url_dr_cr,
  if(JSONHas(if(op = 'd', before_data, after_data), 'URL_USR_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'URL_USR_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'url_usr_name')) AS url_usr_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'URL_LOG_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'URL_LOG_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'url_log_date')) AS url_log_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'URL_REASON'), JSONExtractString(if(op = 'd', before_data, after_data), 'URL_REASON'), JSONExtractString(if(op = 'd', before_data, after_data), 'url_reason')) AS url_reason,
  if(JSONHas(if(op = 'd', before_data, after_data), 'URL_SPRSA_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'URL_SPRSA_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'url_sprsa_type')) AS url_sprsa_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'URL_SPRC_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'URL_SPRC_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'url_sprc_sht_desc')) AS url_sprc_sht_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_high
WHERE lower(source_table) = 'tqc_user_rights_log'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
