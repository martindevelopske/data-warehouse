-- source: GIB.tq_gis.act_ge_bytearray  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'id_')      AS id_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rev_')      AS rev_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'name_')    AS name_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'deployment_id_') AS deployment_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'bytes_')   AS bytes_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'generated_') AS generated_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tenant_id_') AS tenant_id_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'type_')     AS type_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'create_time_') AS create_time_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'root_proc_inst_id_') AS root_proc_inst_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'removal_time_') AS removal_time_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'act_ge_bytearray'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
