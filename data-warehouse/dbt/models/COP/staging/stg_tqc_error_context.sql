-- source: COP.tq_crm.tqc_error_context  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERRC_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ERRC_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'errc_id')) AS errc_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERRC_ERRI_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ERRC_ERRI_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'errc_erri_id')) AS errc_erri_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERRC_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'ERRC_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'errc_name')) AS errc_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERRC_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'ERRC_VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'errc_value')) AS errc_value,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERRC_CREATED_ON'), JSONExtractString(if(op = 'd', before_data, after_data), 'ERRC_CREATED_ON'), JSONExtractString(if(op = 'd', before_data, after_data), 'errc_created_on')) AS errc_created_on,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERRC_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'ERRC_CREATED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'errc_created_by')) AS errc_created_by,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERRC_CHANGED_ON'), JSONExtractString(if(op = 'd', before_data, after_data), 'ERRC_CHANGED_ON'), JSONExtractString(if(op = 'd', before_data, after_data), 'errc_changed_on')) AS errc_changed_on,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ERRC_CHANGED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'ERRC_CHANGED_BY'), JSONExtractString(if(op = 'd', before_data, after_data), 'errc_changed_by')) AS errc_changed_by,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_error_context'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
