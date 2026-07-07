-- source: GIB.tq_gis.act_ru_filter  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractString(if(op = 'd', before_data, after_data), 'id_')      AS id_,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'rev_')      AS rev_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'resource_type_') AS resource_type_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'name_')    AS name_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'owner_')   AS owner_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'query_')   AS query_,
  JSONExtractString(if(op = 'd', before_data, after_data), 'properties_') AS properties_,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'act_ru_filter'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
