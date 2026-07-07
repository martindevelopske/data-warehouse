-- source: GIB.tq_gis.act_hi_taskinst  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'id_')      AS id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'task_def_key_') AS task_def_key_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'proc_def_key_') AS proc_def_key_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'proc_def_id_') AS proc_def_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'root_proc_inst_id_') AS root_proc_inst_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'proc_inst_id_') AS proc_inst_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'execution_id_') AS execution_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'case_def_key_') AS case_def_key_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'case_def_id_') AS case_def_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'case_inst_id_') AS case_inst_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'case_execution_id_') AS case_execution_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'act_inst_id_') AS act_inst_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'parent_task_id_') AS parent_task_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'name_')    AS name_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'description_') AS description_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'owner_')   AS owner_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'assignee_') AS assignee_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'start_time_') AS start_time_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'end_time_') AS end_time_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'duration_') AS duration_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'delete_reason_') AS delete_reason_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'priority_') AS priority_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'due_date_') AS due_date_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'follow_up_date_') AS follow_up_date_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tenant_id_') AS tenant_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'removal_time_') AS removal_time_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'act_hi_taskinst'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
