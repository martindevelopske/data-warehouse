-- source: COP.tq_crm.jbpm4_hist_task  topic: COP_tq_crm_medium
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'DBID_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DBID_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbid_')) AS dbid_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DBVERSION_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DBVERSION_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbversion_')) AS dbversion_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EXECUTION_'), JSONExtractString(if(op = 'd', before_data, after_data), 'EXECUTION_'), JSONExtractString(if(op = 'd', before_data, after_data), 'execution_')) AS execution_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'OUTCOME_'), JSONExtractString(if(op = 'd', before_data, after_data), 'OUTCOME_'), JSONExtractString(if(op = 'd', before_data, after_data), 'outcome_')) AS outcome_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ASSIGNEE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'ASSIGNEE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'assignee_')) AS assignee_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PRIORITY_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PRIORITY_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'priority_')) AS priority_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STATE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'STATE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'state_')) AS state_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CREATE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'CREATE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'create_')) AS create_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'END_'), JSONExtractString(if(op = 'd', before_data, after_data), 'END_'), JSONExtractString(if(op = 'd', before_data, after_data), 'end_')) AS end_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DURATION_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DURATION_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'duration_')) AS duration_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'NEXTIDX_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'NEXTIDX_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'nextidx_')) AS nextidx_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SUPERTASK_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SUPERTASK_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'supertask_')) AS supertask_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_medium
WHERE lower(source_table) = 'jbpm4_hist_task'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
