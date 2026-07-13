-- source: COP.tq_crm.load_towns  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'TOWNCODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'TOWNCODE'), JSONExtractString(if(op = 'd', before_data, after_data), 'towncode')) AS towncode,
  if(JSONHas(if(op = 'd', before_data, after_data), 'COUNTRY'), JSONExtractString(if(op = 'd', before_data, after_data), 'COUNTRY'), JSONExtractString(if(op = 'd', before_data, after_data), 'country')) AS country,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TOWNNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'TOWNNAME'), JSONExtractString(if(op = 'd', before_data, after_data), 'townname')) AS townname,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STSCODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'STSCODE'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'stscode')) AS stscode,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STATEDESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'STATEDESCRIPTION'), JSONExtractString(if(op = 'd', before_data, after_data), 'statedescription')) AS statedescription,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'load_towns'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
