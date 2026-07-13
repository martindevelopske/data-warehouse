-- source: COP.tq_crm.jbpm4_participation  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'DBID_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DBID_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbid_')) AS dbid_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DBVERSION_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DBVERSION_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbversion_')) AS dbversion_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'GROUPID_'), JSONExtractString(if(op = 'd', before_data, after_data), 'GROUPID_'), JSONExtractString(if(op = 'd', before_data, after_data), 'groupid_')) AS groupid_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'USERID_'), JSONExtractString(if(op = 'd', before_data, after_data), 'USERID_'), JSONExtractString(if(op = 'd', before_data, after_data), 'userid_')) AS userid_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TYPE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'TYPE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'type_')) AS type_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TASK_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'TASK_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'task_')) AS task_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SWIMLANE_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SWIMLANE_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'swimlane_')) AS swimlane_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'jbpm4_participation'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
