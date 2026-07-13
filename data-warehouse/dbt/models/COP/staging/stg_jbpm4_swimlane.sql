-- source: COP.tq_crm.jbpm4_swimlane  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'DBID_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DBID_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbid_')) AS dbid_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DBVERSION_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DBVERSION_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbversion_')) AS dbversion_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'NAME_'), JSONExtractString(if(op = 'd', before_data, after_data), 'NAME_'), JSONExtractString(if(op = 'd', before_data, after_data), 'name_')) AS name_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ASSIGNEE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'ASSIGNEE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'assignee_')) AS assignee_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EXECUTION_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'EXECUTION_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'execution_')) AS execution_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'jbpm4_swimlane'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
