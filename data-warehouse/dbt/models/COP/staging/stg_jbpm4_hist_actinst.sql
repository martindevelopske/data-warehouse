-- source: COP.tq_crm.jbpm4_hist_actinst  topic: COP_tq_crm_high
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'DBID_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DBID_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbid_')) AS dbid_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLASS_'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLASS_'), JSONExtractString(if(op = 'd', before_data, after_data), 'class_')) AS class_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DBVERSION_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DBVERSION_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbversion_')) AS dbversion_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HPROCI_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HPROCI_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hproci_')) AS hproci_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TYPE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'TYPE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'type_')) AS type_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EXECUTION_'), JSONExtractString(if(op = 'd', before_data, after_data), 'EXECUTION_'), JSONExtractString(if(op = 'd', before_data, after_data), 'execution_')) AS execution_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACTIVITY_NAME_'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACTIVITY_NAME_'), JSONExtractString(if(op = 'd', before_data, after_data), 'activity_name_')) AS activity_name_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'START_'), JSONExtractString(if(op = 'd', before_data, after_data), 'START_'), JSONExtractString(if(op = 'd', before_data, after_data), 'start_')) AS start_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'END_'), JSONExtractString(if(op = 'd', before_data, after_data), 'END_'), JSONExtractString(if(op = 'd', before_data, after_data), 'end_')) AS end_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DURATION_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DURATION_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'duration_')) AS duration_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TRANSITION_'), JSONExtractString(if(op = 'd', before_data, after_data), 'TRANSITION_'), JSONExtractString(if(op = 'd', before_data, after_data), 'transition_')) AS transition_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'NEXTIDX_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'NEXTIDX_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'nextidx_')) AS nextidx_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HTASK_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HTASK_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'htask_')) AS htask_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_high
WHERE lower(source_table) = 'jbpm4_hist_actinst'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
