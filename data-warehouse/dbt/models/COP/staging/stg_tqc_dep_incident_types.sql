-- source: COP.tq_crm.tqc_dep_incident_types  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'DEPICT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DEPICT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'depict_code')) AS depict_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DEPICT_INCT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DEPICT_INCT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'depict_inct_code')) AS depict_inct_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DEPICT_INCT_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'DEPICT_INCT_SHT_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'depict_inct_sht_desc')) AS depict_inct_sht_desc,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DEPICT_DEP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DEPICT_DEP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'depict_dep_code')) AS depict_dep_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DEPICT_IDEP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DEPICT_IDEP_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'depict_idep_code')) AS depict_idep_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DEPICT_PRIORITY_LVL'), JSONExtractString(if(op = 'd', before_data, after_data), 'DEPICT_PRIORITY_LVL'), JSONExtractString(if(op = 'd', before_data, after_data), 'depict_priority_lvl')) AS depict_priority_lvl,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DEPICT_ESC_DAYS'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DEPICT_ESC_DAYS'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'depict_esc_days')) AS depict_esc_days,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DEPICT_CLOSE_DAYS'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DEPICT_CLOSE_DAYS'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'depict_close_days')) AS depict_close_days,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DEPICT_ESCALATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'DEPICT_ESCALATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'depict_escalate')) AS depict_escalate,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DEPICT_SEND_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'DEPICT_SEND_EMAIL'), JSONExtractString(if(op = 'd', before_data, after_data), 'depict_send_email')) AS depict_send_email,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DEPICT_DEFAULT_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DEPICT_DEFAULT_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'depict_default_usr_code')) AS depict_default_usr_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_dep_incident_types'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
