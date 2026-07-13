-- source: COP.tq_crm.tqc_clients_tracking  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CLNTT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'clntt_code')) AS clntt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTT_UPDATED_FIELDS'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTT_UPDATED_FIELDS'), JSONExtractString(if(op = 'd', before_data, after_data), 'clntt_updated_fields')) AS clntt_updated_fields,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTT_PREV_VALUES'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTT_PREV_VALUES'), JSONExtractString(if(op = 'd', before_data, after_data), 'clntt_prev_values')) AS clntt_prev_values,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTT_UPDATED_VALUES'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTT_UPDATED_VALUES'), JSONExtractString(if(op = 'd', before_data, after_data), 'clntt_updated_values')) AS clntt_updated_values,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTT_DATE_UPDATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTT_DATE_UPDATED'), JSONExtractString(if(op = 'd', before_data, after_data), 'clntt_date_updated')) AS clntt_date_updated,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTT_UPDATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLNTT_UPDATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'clntt_updated_by')) AS clntt_updated_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLNTT_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CLNTT_CLNT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'clntt_clnt_code')) AS clntt_clnt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_clients_tracking'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
