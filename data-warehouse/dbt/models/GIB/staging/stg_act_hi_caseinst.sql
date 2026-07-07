-- source: GIB.tq_gis.act_hi_caseinst  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'id_')      AS id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'case_inst_id_') AS case_inst_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'business_key_') AS business_key_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'case_def_id_') AS case_def_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'create_time_') AS create_time_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'close_time_') AS close_time_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'duration_') AS duration_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'state_')    AS state_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'create_user_id_') AS create_user_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'super_case_instance_id_') AS super_case_instance_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'super_process_instance_id_') AS super_process_instance_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tenant_id_') AS tenant_id_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'act_hi_caseinst'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
