-- source: COP.tq_crm.databasechangeloglock  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'id')) AS id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LOCKED'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'LOCKED'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'locked')) AS locked,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LOCKGRANTED'), JSONExtractString(if(op = 'd', before_data, after_data), 'LOCKGRANTED'), JSONExtractString(if(op = 'd', before_data, after_data), 'lockgranted')) AS lockgranted,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LOCKEDBY'), JSONExtractString(if(op = 'd', before_data, after_data), 'LOCKEDBY'), JSONExtractString(if(op = 'd', before_data, after_data), 'lockedby')) AS lockedby,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'databasechangeloglock'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
