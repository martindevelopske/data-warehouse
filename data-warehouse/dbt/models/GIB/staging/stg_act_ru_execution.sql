-- source: GIB.tq_gis.act_ru_execution  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'id_')      AS id_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rev_')      AS rev_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'root_proc_inst_id_') AS root_proc_inst_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'proc_inst_id_') AS proc_inst_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'business_key_') AS business_key_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'parent_id_') AS parent_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'proc_def_id_') AS proc_def_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'super_exec_') AS super_exec_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'super_case_exec_') AS super_case_exec_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'case_inst_id_') AS case_inst_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'act_id_')  AS act_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'act_inst_id_') AS act_inst_id_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'is_active_') AS is_active_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'is_concurrent_') AS is_concurrent_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'is_scope_') AS is_scope_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'is_event_scope_') AS is_event_scope_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'suspension_state_') AS suspension_state_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'cached_ent_state_') AS cached_ent_state_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sequence_counter_') AS sequence_counter_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tenant_id_') AS tenant_id_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'act_ru_execution'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
