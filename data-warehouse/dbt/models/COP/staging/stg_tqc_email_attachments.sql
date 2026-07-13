-- source: COP.tq_crm.tqc_email_attachments  topic: COP_tq_crm_low
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'EATT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'EATT_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'eatt_code')) AS eatt_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EATT_EMAIL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'EATT_EMAIL_CODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'eatt_email_code')) AS eatt_email_code,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EATT_PATH'), JSONExtractString(if(op = 'd', before_data, after_data), 'EATT_PATH'), JSONExtractString(if(op = 'd', before_data, after_data), 'eatt_path')) AS eatt_path,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EATT_FILENAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'EATT_FILENAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'eatt_filename')) AS eatt_filename,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EATT_FILE'), JSONExtractString(if(op = 'd', before_data, after_data), 'EATT_FILE'), JSONExtractString(if(op = 'd', before_data, after_data), 'eatt_file')) AS eatt_file,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_low
WHERE lower(source_table) = 'tqc_email_attachments'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
