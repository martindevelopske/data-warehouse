-- source: GIB.tq_gis.gin_api_field_mapping  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'afm_id')    AS afm_id,
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'afm_ad_id') AS afm_ad_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'afm_node_path') AS afm_node_path,
  JSONExtractString(if(op = 'd', before_data, after_data), 'afm_response_field') AS afm_response_field,
  JSONExtractString(if(op = 'd', before_data, after_data), 'afm_source_table') AS afm_source_table,
  JSONExtractString(if(op = 'd', before_data, after_data), 'afm_source_column') AS afm_source_column,
  JSONExtractString(if(op = 'd', before_data, after_data), 'afm_transform_expression') AS afm_transform_expression,
  JSONExtractString(if(op = 'd', before_data, after_data), 'afm_data_type') AS afm_data_type,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_api_field_mapping'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
