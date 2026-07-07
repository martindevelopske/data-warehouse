-- source: GIB.tq_gis.act_ru_authorization  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'id_')      AS id_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rev_')      AS rev_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'type_')     AS type_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'group_id_') AS group_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'user_id_') AS user_id_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'resource_type_') AS resource_type_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'resource_id_') AS resource_id_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'perms_')    AS perms_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'removal_time_') AS removal_time_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'root_proc_inst_id_') AS root_proc_inst_id_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'act_ru_authorization'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
