-- source: GIB.tq_gis.gin_vehicle_make_model  topic: GIB_tq_gis_reference
SELECT DISTINCT
  JSONExtractFloat(if(op = 'd', before_data, after_data), 'vmm_code')  AS vmm_code,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vmm_make') AS vmm_make,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vmm_model') AS vmm_model,
  JSONExtractString(if(op = 'd', before_data, after_data), 'vmm_variant') AS vmm_variant,
  op = 'd'                                                               AS is_deleted,
  op,
  toDateTime(toUInt64(ts_ms) / 1000)                               AS changed_at
FROM raw.GIB_tq_gis_reference
WHERE source_table = 'gin_vehicle_make_model'
  AND op IN ('c', 'u', 'd', 'r')
  AND (after_data != '' OR before_data != '')
