-- source: COP.tq_crm.tqc_channels  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHANNEL_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'CHANNEL_ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'channel_id')) AS channel_id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHANNEL_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'CHANNEL_NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'channel_name')) AS channel_name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CHANNEL_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'CHANNEL_DESC'), JSONExtractString(if(op = 'd', before_data, after_data), 'channel_desc')) AS channel_desc,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'tqc_channels'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
