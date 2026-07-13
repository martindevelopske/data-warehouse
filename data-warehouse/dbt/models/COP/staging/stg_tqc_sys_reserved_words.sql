-- source: COP.tq_crm.tqc_sys_reserved_words  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSRW_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSRW_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsrw_code')) AS tsrw_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSRW_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSRW_SYS_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsrw_sys_code')) AS tsrw_sys_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSRW_TSRC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TSRW_TSRC_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'tsrw_tsrc_code')) AS tsrw_tsrc_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSRW_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSRW_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsrw_type')) AS tsrw_type,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSRW_EDITABLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSRW_EDITABLE'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsrw_editable')) AS tsrw_editable,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSRW_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSRW_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsrw_name')) AS tsrw_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TSRW_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'TSRW_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'tsrw_desc')) AS tsrw_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_sys_reserved_words'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
