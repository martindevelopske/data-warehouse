-- source: GIB.tq_gis.gin_email_attachments  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ema_code')  AS ema_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ema_not_code') AS ema_not_code,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ema_rpt_code') AS ema_rpt_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ema_description') AS ema_description,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ema_msgt_code') AS ema_msgt_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_email_attachments'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
