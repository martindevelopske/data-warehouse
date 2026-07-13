-- source: COP.tq_crm.tqc_approval_details  topic: COP_tq_crm_medium
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'APD_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'APD_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'apd_id')) AS apd_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'APD_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'APD_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'apd_sys_code')) AS apd_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'APD_SPRSA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'APD_SPRSA_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'apd_sprsa_code')) AS apd_sprsa_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'APD_DATE_CREATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'APD_DATE_CREATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'apd_date_created')) AS apd_date_created,
  if(JSONHas(if(op = 'd', before_data, after_data), 'APD_DATE_APPROVED'), JSONExtractString(if(op = 'd', before_data, after_data), 'APD_DATE_APPROVED'), JSONExtractString(if(op = 'd', before_data, after_data), 'apd_date_approved')) AS apd_date_approved,
  if(JSONHas(if(op = 'd', before_data, after_data), 'APD_ACTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'APD_ACTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'apd_action')) AS apd_action,
  if(JSONHas(if(op = 'd', before_data, after_data), 'APD_COMMENTS'), JSONExtractString(if(op = 'd', before_data, after_data), 'APD_COMMENTS'), JSONExtractString(if(op = 'd', before_data, after_data), 'apd_comments')) AS apd_comments,
  if(JSONHas(if(op = 'd', before_data, after_data), 'APD_USRID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'APD_USRID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'apd_usrid')) AS apd_usrid,
  if(JSONHas(if(op = 'd', before_data, after_data), 'APD_LEVEL'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'APD_LEVEL'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'apd_level')) AS apd_level,
  if(JSONHas(if(op = 'd', before_data, after_data), 'APD_TRANS_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'APD_TRANS_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'apd_trans_id')) AS apd_trans_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'APD_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'APD_DESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'apd_description')) AS apd_description,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_medium
WHERE lower(source_table) = 'tqc_approval_details'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
