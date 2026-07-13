-- source: COP.tq_crm.country  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'id')) AS id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ISO'), JSONExtractString(if(op = 'd', before_data, after_data), 'ISO'), JSONExtractString(if(op = 'd', before_data, after_data), 'iso')) AS iso,
  if(JSONHas(if(op = 'd', before_data, after_data), 'NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'NAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'name')) AS name,
  if(JSONHas(if(op = 'd', before_data, after_data), 'NICENAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'NICENAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'nicename')) AS nicename,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ISO3'), JSONExtractString(if(op = 'd', before_data, after_data), 'ISO3'), JSONExtractString(if(op = 'd', before_data, after_data), 'iso3')) AS iso3,
  if(JSONHas(if(op = 'd', before_data, after_data), 'NUMCODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'NUMCODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'numcode')) AS numcode,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PHONECODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PHONECODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'phonecode')) AS phonecode,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'country'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
