-- source: GIB.tq_gis.act_hi_identitylink  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'id_')      AS id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'timestamp_') AS timestamp_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'type_')    AS type_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'user_id_') AS user_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'group_id_') AS group_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'task_id_') AS task_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'root_proc_inst_id_') AS root_proc_inst_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'proc_def_id_') AS proc_def_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'operation_type_') AS operation_type_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'assigner_id_') AS assigner_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'proc_def_key_') AS proc_def_key_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tenant_id_') AS tenant_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'removal_time_') AS removal_time_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'act_hi_identitylink'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
