-- source: COP.tq_crm.tqc_sys_mod_subunits_details  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSMSD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSMSD_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsmsd_code')) AS tsmsd_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSMSD_TSMS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSMSD_TSMS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsmsd_tsms_code')) AS tsmsd_tsms_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSMSD_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSMSD_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsmsd_name')) AS tsmsd_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSMSD_PROMPT'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSMSD_PROMPT'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsmsd_prompt')) AS tsmsd_prompt,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSMSD_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSMSD_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsmsd_type')) AS tsmsd_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSMSD_ORDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSMSD_ORDER'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsmsd_order')) AS tsmsd_order,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSMSD_PARENT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSMSD_PARENT'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsmsd_parent')) AS tsmsd_parent,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSMSD_MORE_DTLS_APPL'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSMSD_MORE_DTLS_APPL'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsmsd_more_dtls_appl')) AS tsmsd_more_dtls_appl,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSMSD_MORE_DTLS'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSMSD_MORE_DTLS'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsmsd_more_dtls')) AS tsmsd_more_dtls,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSMSD_ROOT'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSMSD_ROOT'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsmsd_root')) AS tsmsd_root,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSMSD_MORE_DTLS_REQUIRED'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSMSD_MORE_DTLS_REQUIRED'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsmsd_more_dtls_required')) AS tsmsd_more_dtls_required,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSMSD_TMSC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSMSD_TMSC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsmsd_tmsc_code')) AS tsmsd_tmsc_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_sys_mod_subunits_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
