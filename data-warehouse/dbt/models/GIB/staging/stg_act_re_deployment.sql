-- source: GIB.tq_gis.act_re_deployment  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'id_')      AS id_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'name_')    AS name_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'deploy_time_') AS deploy_time_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'source_')  AS source_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'tenant_id_') AS tenant_id_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'act_re_deployment'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
