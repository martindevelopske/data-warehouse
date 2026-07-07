-- source: GIB.tq_gis.gin_api_node  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'an_id')     AS an_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'an_ad_id')  AS an_ad_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'an_name')  AS an_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'an_path')  AS an_path,
  JSONExtractString(if(op = 'd', before_data, after_data), 'an_type')  AS an_type,
  JSONExtractString(if(op = 'd', before_data, after_data), 'an_parent_node_path') AS an_parent_node_path,
  JSONExtractString(if(op = 'd', before_data, after_data), 'an_group_by_column') AS an_group_by_column,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_api_node'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
