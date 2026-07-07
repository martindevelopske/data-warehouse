-- source: GIB.tq_gis.act_ru_event_subscr  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'id_')      AS id_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rev_')      AS rev_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'event_type_') AS event_type_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'event_name_') AS event_name_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'execution_id_') AS execution_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'proc_inst_id_') AS proc_inst_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'activity_id_') AS activity_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'configuration_') AS configuration_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'created_') AS created_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tenant_id_') AS tenant_id_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'act_ru_event_subscr'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
