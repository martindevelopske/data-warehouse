-- source: GIB.tq_gis.gin_web_vehicle_use_vehicle_make_mappings  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vehicle_use_scl_code') AS vehicle_use_scl_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vehicle_make_code') AS vehicle_make_code,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_web_vehicle_use_vehicle_make_mappings'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
