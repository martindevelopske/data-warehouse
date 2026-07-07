-- source: GIB.tq_gis.act_hi_ext_task_log  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'id_')      AS id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'timestamp_') AS timestamp_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ext_task_id_') AS ext_task_id_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'retries_')  AS retries_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'topic_name_') AS topic_name_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'worker_id_') AS worker_id_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'priority_') AS priority_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'error_msg_') AS error_msg_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'error_details_id_') AS error_details_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'act_id_')  AS act_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'act_inst_id_') AS act_inst_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'execution_id_') AS execution_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'root_proc_inst_id_') AS root_proc_inst_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'proc_inst_id_') AS proc_inst_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'proc_def_id_') AS proc_def_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'proc_def_key_') AS proc_def_key_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tenant_id_') AS tenant_id_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'state_')    AS state_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'removal_time_') AS removal_time_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'act_hi_ext_task_log'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
