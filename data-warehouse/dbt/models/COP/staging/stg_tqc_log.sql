-- source: COP.tq_crm.tqc_log  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'LOG_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'LOG_DATE'), JSONExtractString(if(op = 'd', before_data, after_data), 'log_date')) AS log_date,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LOG_TEXT'), JSONExtractString(if(op = 'd', before_data, after_data), 'LOG_TEXT'), JSONExtractString(if(op = 'd', before_data, after_data), 'log_text')) AS log_text,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LOG_SYS'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'LOG_SYS'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'log_sys')) AS log_sys,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LOG_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'LOG_TYPE'), JSONExtractString(if(op = 'd', before_data, after_data), 'log_type')) AS log_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_log'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
