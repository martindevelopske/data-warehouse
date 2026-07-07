-- source: GIB.tq_gis.act_hi_decinst  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'id_')      AS id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dec_def_id_') AS dec_def_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dec_def_key_') AS dec_def_key_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dec_def_name_') AS dec_def_name_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'proc_def_key_') AS proc_def_key_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'proc_def_id_') AS proc_def_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'proc_inst_id_') AS proc_inst_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'case_def_key_') AS case_def_key_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'case_def_id_') AS case_def_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'case_inst_id_') AS case_inst_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'act_inst_id_') AS act_inst_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'act_id_')  AS act_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'eval_time_') AS eval_time_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'removal_time_') AS removal_time_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'collect_value_') AS collect_value_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'user_id_') AS user_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'root_dec_inst_id_') AS root_dec_inst_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'root_proc_inst_id_') AS root_proc_inst_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dec_req_id_') AS dec_req_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dec_req_key_') AS dec_req_key_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tenant_id_') AS tenant_id_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'act_hi_decinst'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
