-- source: COP.tq_crm.microsoftdtproperties  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'ID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'id')) AS id,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OBJECTID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'OBJECTID'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'objectid')) AS objectid,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PROPERTY'), JSONExtractString(if(op = 'd', before_data, after_data), 'PROPERTY'), JSONExtractString(if(op = 'd', before_data, after_data), 'property')) AS property,
  if(JSONHas(if(op = 'd', before_data, after_data), 'VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'VALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'value')) AS value,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LVALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'LVALUE'), JSONExtractString(if(op = 'd', before_data, after_data), 'lvalue')) AS lvalue,
  if(JSONHas(if(op = 'd', before_data, after_data), 'VERSION'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'VERSION'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'version')) AS version,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'microsoftdtproperties'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
