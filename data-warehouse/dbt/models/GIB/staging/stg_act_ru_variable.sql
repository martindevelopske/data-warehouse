-- source: GIB.tq_gis.act_ru_variable  topic: GIB_tq_gis_low
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'id_')      AS id_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rev_')      AS rev_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'type_')    AS type_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'name_')    AS name_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'execution_id_') AS execution_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'proc_inst_id_') AS proc_inst_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'proc_def_id_') AS proc_def_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'case_execution_id_') AS case_execution_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'case_inst_id_') AS case_inst_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'task_id_') AS task_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'batch_id_') AS batch_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bytearray_id_') AS bytearray_id_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'double_')   AS double_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'long_')     AS long_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'text_')    AS text_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'text2_')   AS text2_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'var_scope_') AS var_scope_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'sequence_counter_') AS sequence_counter_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'is_concurrent_local_') AS is_concurrent_local_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tenant_id_') AS tenant_id_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_low
WHERE source_table = 'act_ru_variable'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
