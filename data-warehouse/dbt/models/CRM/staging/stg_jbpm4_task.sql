-- source: CRM.tq_crm.jbpm4_task  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbid_')     AS dbid_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'class_')   AS class_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbversion_') AS dbversion_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'name_')    AS name_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'descr_')   AS descr_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'state_')   AS state_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'susphiststate_') AS susphiststate_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'assignee_') AS assignee_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'form_')    AS form_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'priority_') AS priority_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'create_')  AS create_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'duedate_') AS duedate_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'progress_') AS progress_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'signalling_') AS signalling_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'execution_id_') AS execution_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'activity_name_') AS activity_name_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'hasvars_')  AS hasvars_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'supertask_') AS supertask_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'execution_') AS execution_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'procinst_') AS procinst_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'swimlane_') AS swimlane_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'taskdefname_') AS taskdefname_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'jbpm4_task'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
