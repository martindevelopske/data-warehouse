-- source: COP.tq_crm.tqc_statuses  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'STATUS_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'STATUS_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'status_id')) AS status_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STATUS_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'STATUS_CODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'status_code')) AS status_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STATUS_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'STATUS_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'status_desc')) AS status_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_statuses'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
