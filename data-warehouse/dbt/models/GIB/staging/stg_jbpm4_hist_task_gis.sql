-- source: GIB.tq_gis.jbpm4_hist_task_gis  topic: GIB_tq_gis_high
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbid_')     AS dbid_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'dbversion_') AS dbversion_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'execution_') AS execution_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'outcome_') AS outcome_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'assignee_') AS assignee_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'priority_') AS priority_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'state_')   AS state_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'create_')  AS create_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'end_')     AS end_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'duration_') AS duration_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'nextidx_')  AS nextidx_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'supertask_') AS supertask_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_high
WHERE source_table = 'jbpm4_hist_task_gis'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
