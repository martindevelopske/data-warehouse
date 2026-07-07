-- source: GIB.tq_gis.act_hi_procinst  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'id_')      AS id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'proc_inst_id_') AS proc_inst_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'business_key_') AS business_key_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'proc_def_key_') AS proc_def_key_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'proc_def_id_') AS proc_def_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'start_time_') AS start_time_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'end_time_') AS end_time_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'removal_time_') AS removal_time_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'duration_') AS duration_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'start_user_id_') AS start_user_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'start_act_id_') AS start_act_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'end_act_id_') AS end_act_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'super_process_instance_id_') AS super_process_instance_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'root_proc_inst_id_') AS root_proc_inst_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'super_case_instance_id_') AS super_case_instance_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'case_inst_id_') AS case_inst_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'delete_reason_') AS delete_reason_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tenant_id_') AS tenant_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'state_')   AS state_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'act_hi_procinst'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
