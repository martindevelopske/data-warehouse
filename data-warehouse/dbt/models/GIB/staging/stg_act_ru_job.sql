-- source: GIB.tq_gis.act_ru_job  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'id_')      AS id_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rev_')      AS rev_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'type_')    AS type_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lock_exp_time_') AS lock_exp_time_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'lock_owner_') AS lock_owner_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'exclusive_') AS exclusive_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'execution_id_') AS execution_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'root_proc_inst_id_') AS root_proc_inst_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'process_instance_id_') AS process_instance_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'process_def_id_') AS process_def_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'process_def_key_') AS process_def_key_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'retries_')  AS retries_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'exception_stack_id_') AS exception_stack_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'exception_msg_') AS exception_msg_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'failed_act_id_') AS failed_act_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'duedate_') AS duedate_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'repeat_')  AS repeat_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'repeat_offset_') AS repeat_offset_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'handler_type_') AS handler_type_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'handler_cfg_') AS handler_cfg_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'deployment_id_') AS deployment_id_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'suspension_state_') AS suspension_state_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'job_def_id_') AS job_def_id_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'priority_') AS priority_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sequence_counter_') AS sequence_counter_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tenant_id_') AS tenant_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'create_time_') AS create_time_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'last_failure_log_id_') AS last_failure_log_id_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'act_ru_job'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
