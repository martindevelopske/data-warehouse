-- source: GIB.tq_gis.act_hi_op_log  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'id_')      AS id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'deployment_id_') AS deployment_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'proc_def_id_') AS proc_def_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'proc_def_key_') AS proc_def_key_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'root_proc_inst_id_') AS root_proc_inst_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'proc_inst_id_') AS proc_inst_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'execution_id_') AS execution_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'case_def_id_') AS case_def_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'case_inst_id_') AS case_inst_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'case_execution_id_') AS case_execution_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'task_id_') AS task_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'job_id_')  AS job_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'job_def_id_') AS job_def_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'batch_id_') AS batch_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'user_id_') AS user_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'timestamp_') AS timestamp_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'operation_type_') AS operation_type_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'operation_id_') AS operation_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'entity_type_') AS entity_type_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'property_') AS property_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'org_value_') AS org_value_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'new_value_') AS new_value_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tenant_id_') AS tenant_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'removal_time_') AS removal_time_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'category_') AS category_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'external_task_id_') AS external_task_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'annotation_') AS annotation_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'act_hi_op_log'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
