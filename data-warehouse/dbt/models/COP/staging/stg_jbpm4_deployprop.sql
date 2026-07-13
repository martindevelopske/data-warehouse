-- source: COP.tq_crm.jbpm4_deployprop  topic: COP_tq_crm_low
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'DBID_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DBID_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbid_')) AS dbid_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DEPLOYMENT_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DEPLOYMENT_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'deployment_')) AS deployment_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OBJNAME_'), JSONExtractString(if(op = 'd', before_data, after_data), 'OBJNAME_'), JSONExtractString(if(op = 'd', before_data, after_data), 'objname_')) AS objname_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'KEY_'), JSONExtractString(if(op = 'd', before_data, after_data), 'KEY_'), JSONExtractString(if(op = 'd', before_data, after_data), 'key_')) AS key_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STRINGVAL_'), JSONExtractString(if(op = 'd', before_data, after_data), 'STRINGVAL_'), JSONExtractString(if(op = 'd', before_data, after_data), 'stringval_')) AS stringval_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'LONGVAL_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'LONGVAL_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'longval_')) AS longval_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_low
WHERE lower(source_table) = 'jbpm4_deployprop'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
