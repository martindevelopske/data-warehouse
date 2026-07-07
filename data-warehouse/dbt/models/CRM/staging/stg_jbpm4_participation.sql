-- source: CRM.tq_crm.jbpm4_participation  topic: CRM_tq_crm_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbid_')     AS dbid_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbversion_') AS dbversion_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'groupid_') AS groupid_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'userid_')  AS userid_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'type_')    AS type_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'task_')     AS task_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'swimlane_') AS swimlane_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.CRM_tq_crm_reference
WHERE source_table = 'jbpm4_participation'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
