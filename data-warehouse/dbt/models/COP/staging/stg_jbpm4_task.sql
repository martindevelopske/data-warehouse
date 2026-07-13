-- source: COP.tq_crm.jbpm4_task  topic: COP_tq_crm_reference
SELECT DISTINCT
  if(JSONHas(if(op = 'd', before_data, after_data), 'DBID_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DBID_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbid_')) AS dbid_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CLASS_'), JSONExtractString(if(op = 'd', before_data, after_data), 'CLASS_'), JSONExtractString(if(op = 'd', before_data, after_data), 'class_')) AS class_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DBVERSION_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'DBVERSION_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbversion_')) AS dbversion_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'NAME_'), JSONExtractString(if(op = 'd', before_data, after_data), 'NAME_'), JSONExtractString(if(op = 'd', before_data, after_data), 'name_')) AS name_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DESCR_'), JSONExtractString(if(op = 'd', before_data, after_data), 'DESCR_'), JSONExtractString(if(op = 'd', before_data, after_data), 'descr_')) AS descr_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'STATE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'STATE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'state_')) AS state_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SUSPHISTSTATE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'SUSPHISTSTATE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'susphiststate_')) AS susphiststate_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ASSIGNEE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'ASSIGNEE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'assignee_')) AS assignee_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'FORM_'), JSONExtractString(if(op = 'd', before_data, after_data), 'FORM_'), JSONExtractString(if(op = 'd', before_data, after_data), 'form_')) AS form_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PRIORITY_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PRIORITY_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'priority_')) AS priority_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'CREATE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'CREATE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'create_')) AS create_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'DUEDATE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'DUEDATE_'), JSONExtractString(if(op = 'd', before_data, after_data), 'duedate_')) AS duedate_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PROGRESS_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PROGRESS_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'progress_')) AS progress_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SIGNALLING_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SIGNALLING_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'signalling_')) AS signalling_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EXECUTION_ID_'), JSONExtractString(if(op = 'd', before_data, after_data), 'EXECUTION_ID_'), JSONExtractString(if(op = 'd', before_data, after_data), 'execution_id_')) AS execution_id_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'ACTIVITY_NAME_'), JSONExtractString(if(op = 'd', before_data, after_data), 'ACTIVITY_NAME_'), JSONExtractString(if(op = 'd', before_data, after_data), 'activity_name_')) AS activity_name_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'HASVARS_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'HASVARS_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'hasvars_')) AS hasvars_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SUPERTASK_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SUPERTASK_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'supertask_')) AS supertask_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'EXECUTION_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'EXECUTION_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'execution_')) AS execution_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'PROCINST_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'PROCINST_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'procinst_')) AS procinst_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'SWIMLANE_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'SWIMLANE_'), JSONExtractFloat(if(op = 'd', before_data, after_data), 'swimlane_')) AS swimlane_,
  if(JSONHas(if(op = 'd', before_data, after_data), 'TASKDEFNAME_'), JSONExtractString(if(op = 'd', before_data, after_data), 'TASKDEFNAME_'), JSONExtractString(if(op = 'd', before_data, after_data), 'taskdefname_')) AS taskdefname_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.COP_tq_crm_reference
WHERE lower(source_table) = 'jbpm4_task'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
