-- source: GIB.tq_gis.act_hi_job_log  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'id_')      AS id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'timestamp_') AS timestamp_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'job_id_')  AS job_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'job_duedate_') AS job_duedate_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'job_retries_') AS job_retries_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'job_priority_') AS job_priority_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'job_exception_msg_') AS job_exception_msg_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'job_exception_stack_id_') AS job_exception_stack_id_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'job_state_') AS job_state_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'job_def_id_') AS job_def_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'job_def_type_') AS job_def_type_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'job_def_configuration_') AS job_def_configuration_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'act_id_')  AS act_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'failed_act_id_') AS failed_act_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'execution_id_') AS execution_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'root_proc_inst_id_') AS root_proc_inst_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'process_instance_id_') AS process_instance_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'process_def_id_') AS process_def_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'process_def_key_') AS process_def_key_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'deployment_id_') AS deployment_id_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sequence_counter_') AS sequence_counter_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tenant_id_') AS tenant_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'hostname_') AS hostname_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'removal_time_') AS removal_time_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'act_hi_job_log'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
