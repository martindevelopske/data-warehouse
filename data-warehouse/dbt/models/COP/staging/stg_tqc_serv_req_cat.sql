-- source: COP.tq_crm.tqc_serv_req_cat  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSRC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSRC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsrc_code')) AS tsrc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSRC_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSRC_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsrc_name')) AS tsrc_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSRC_VALIDITY'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSRC_VALIDITY'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsrc_validity')) AS tsrc_validity,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSRC_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSRC_USR_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsrc_usr_code')) AS tsrc_usr_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSRC_BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSRC_BRN_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsrc_brn_code')) AS tsrc_brn_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSRC_SRT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSRC_SRT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsrc_srt_code')) AS tsrc_srt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSRC_DEFAULT'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSRC_DEFAULT'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsrc_default')) AS tsrc_default,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_serv_req_cat'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
