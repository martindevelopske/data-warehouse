-- source: GIB.tq_gis.act_hi_caseactinst  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'id_')      AS id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'parent_act_inst_id_') AS parent_act_inst_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'case_def_id_') AS case_def_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'case_inst_id_') AS case_inst_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'case_act_id_') AS case_act_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'task_id_') AS task_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'call_proc_inst_id_') AS call_proc_inst_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'call_case_inst_id_') AS call_case_inst_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'case_act_name_') AS case_act_name_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'case_act_type_') AS case_act_type_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'create_time_') AS create_time_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'end_time_') AS end_time_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'duration_') AS duration_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'state_')    AS state_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'required_') AS required_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tenant_id_') AS tenant_id_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'act_hi_caseactinst'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
