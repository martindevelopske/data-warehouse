-- source: GIB.tq_gis.act_ru_case_sentry_part  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'id_')      AS id_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rev_')      AS rev_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'case_inst_id_') AS case_inst_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'case_exec_id_') AS case_exec_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'sentry_id_') AS sentry_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'type_')    AS type_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'source_case_exec_id_') AS source_case_exec_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'standard_event_') AS standard_event_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'source_')  AS source_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'variable_event_') AS variable_event_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'variable_name_') AS variable_name_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'satisfied_') AS satisfied_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tenant_id_') AS tenant_id_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'act_ru_case_sentry_part'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
