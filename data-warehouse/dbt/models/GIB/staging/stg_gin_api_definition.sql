-- source: GIB.tq_gis.gin_api_definition  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'ad_id')     AS ad_id,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ad_name')  AS ad_name,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ad_base_table') AS ad_base_table,
  JSONExtractString(if(op = 'd', before_data, after_data), 'ad_description') AS ad_description,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_api_definition'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
