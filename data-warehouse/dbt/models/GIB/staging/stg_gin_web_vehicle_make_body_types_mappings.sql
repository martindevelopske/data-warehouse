-- source: GIB.tq_gis.gin_web_vehicle_make_body_types_mappings  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vehicle_make_code') AS vehicle_make_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'body_type_code') AS body_type_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_vehicle_make_body_types_mappings'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
