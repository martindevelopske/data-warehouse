-- source: GIB.tq_gis.act_re_case_def  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'id_')      AS id_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rev_')      AS rev_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'category_') AS category_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'name_')    AS name_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'key_')     AS key_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'version_')  AS version_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'deployment_id_') AS deployment_id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'resource_name_') AS resource_name_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'dgrm_resource_name_') AS dgrm_resource_name_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tenant_id_') AS tenant_id_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'history_ttl_') AS history_ttl_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'act_re_case_def'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
